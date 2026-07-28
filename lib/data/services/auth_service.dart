import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

/// Central authentication + user-provisioning service.
///
/// Design notes:
/// - Only Customers can self-register (`registerCustomer`). Vendor and Rider
///   accounts are provisioned exclusively by the Super Admin, per the spec
///   ("Vendors cannot create their own shops" / accounts are assigned).
/// - `createStaffAccount` is used by the Super Admin dashboard to create a
///   Vendor or Rider auth user WITHOUT signing the admin out. Firebase Auth
///   signs in whichever user you just created on the *default* app instance,
///   so we spin up a short-lived secondary [FirebaseApp] to do the creation,
///   then immediately delete that secondary app. The admin's own session on
///   the default app is untouched.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();
  User? get currentFirebaseUser => _auth.currentUser;

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _db.collection('users');

  // ---------------------------------------------------------------------
  // CUSTOMER SELF SIGN-UP
  // ---------------------------------------------------------------------
  Future<UserModel> registerCustomer({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final uid = cred.user!.uid;

    final user = UserModel(
      uid: uid,
      name: name.trim(),
      email: email.trim(),
      phone: phone.trim(),
      role: UserRole.customer,
    );

    await _usersRef.doc(uid).set(user.toMap());
    await cred.user!.updateDisplayName(name.trim());
    return user;
  }

  // ---------------------------------------------------------------------
  // LOGIN (shared by all 4 roles)
  // ---------------------------------------------------------------------
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final doc = await _usersRef.doc(cred.user!.uid).get();
    if (!doc.exists) {
      await _auth.signOut();
      throw FirebaseAuthException(
        code: 'user-record-missing',
        message: 'No profile found for this account. Contact Super Admin.',
      );
    }
    final user = UserModel.fromDoc(doc);
    if (!user.isActive) {
      await _auth.signOut();
      throw FirebaseAuthException(
        code: 'user-disabled',
        message: 'This account has been deactivated by the Super Admin.',
      );
    }
    return user;
  }

  Future<void> logout() => _auth.signOut();

  // ---------------------------------------------------------------------
  // FORGOT PASSWORD
  // ---------------------------------------------------------------------
  Future<void> sendPasswordReset(String email) {
    return _auth.sendPasswordResetEmail(email: email.trim());
  }

  // ---------------------------------------------------------------------
  // PHONE OTP VERIFICATION (used during customer sign-up)
  // ---------------------------------------------------------------------
  Future<void> sendOtp({
    required String phoneNumber,
    required void Function(String verificationId) onCodeSent,
    required void Function(FirebaseAuthException e) onFailed,
    required void Function(PhoneAuthCredential credential) onAutoVerified,
  }) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: onAutoVerified,
      verificationFailed: onFailed,
      codeSent: (verificationId, resendToken) => onCodeSent(verificationId),
      codeAutoRetrievalTimeout: (verificationId) {},
      timeout: const Duration(seconds: 60),
    );
  }

  Future<UserCredential> confirmOtp({
    required String verificationId,
    required String smsCode,
  }) {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    return _auth.signInWithCredential(credential);
  }

  // ---------------------------------------------------------------------
  // SUPER ADMIN: CREATE VENDOR / RIDER ACCOUNTS
  // ---------------------------------------------------------------------
  Future<UserModel> createStaffAccount({
    required String name,
    required String email,
    required String phone,
    required String temporaryPassword,
    required UserRole role, // vendor or rider
    String? shopId,
    String? vehicleType,
  }) async {
    assert(role == UserRole.vendor || role == UserRole.rider);

    // Use a throwaway secondary app so the Super Admin's own session
    // (on the default Firebase app) is never touched.
    final secondaryApp = await Firebase.initializeApp(
      name: 'staffProvisioning-${DateTime.now().microsecondsSinceEpoch}',
      options: Firebase.app().options,
    );

    try {
      final secondaryAuth = FirebaseAuth.instanceFor(app: secondaryApp);
      final cred = await secondaryAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: temporaryPassword,
      );
      final uid = cred.user!.uid;

      final user = UserModel(
        uid: uid,
        name: name.trim(),
        email: email.trim(),
        phone: phone.trim(),
        role: role,
        shopId: shopId,
        vehicleType: vehicleType,
      );

      await _usersRef.doc(uid).set(user.toMap());
      await secondaryAuth.signOut();
      return user;
    } finally {
      await secondaryApp.delete();
    }
  }

  // ---------------------------------------------------------------------
  // FETCH CURRENT USER PROFILE (used by SplashController for role redirect)
  // ---------------------------------------------------------------------
  Future<UserModel?> fetchCurrentUserProfile() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    final doc = await _usersRef.doc(uid).get();
    if (!doc.exists) return null;
    return UserModel.fromDoc(doc);
  }
}
