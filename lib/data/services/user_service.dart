import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

/// Super Admin's view over all users: list vendors/riders/customers,
/// deactivate accounts, etc. (Account *creation* for staff lives in
/// AuthService.createStaffAccount — this service is for querying/managing
/// users that already exist.)
class UserService {
  final _db = FirebaseFirestore.instance;
  CollectionReference<Map<String, dynamic>> get _users => _db.collection('users');

  Stream<List<UserModel>> streamByRole(UserRole role) {
    return _users
        .where('role', isEqualTo: roleToString(role))
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => UserModel.fromDoc(d)).toList());
  }

  Future<void> setActive(String uid, bool isActive) {
    return _users.doc(uid).update({'isActive': isActive});
  }

  Future<UserModel?> getUser(String uid) async {
    final doc = await _users.doc(uid).get();
    return doc.exists ? UserModel.fromDoc(doc) : null;
  }
}
