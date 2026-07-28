import 'package:get/get.dart';
import '../../../data/services/auth_service.dart';
import '../../../data/models/user_model.dart';
import '../../routes/app_routes.dart';

/// Decides where to send the user on app launch:
/// - Not logged in -> Login
/// - Logged in -> read `role` from Firestore -> correct dashboard
class SplashController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  @override
  void onReady() {
    super.onReady();
    _redirect();
  }

  Future<void> _redirect() async {
    // Small delay purely for splash branding visibility, not a loading fake-out.
    await Future.delayed(const Duration(milliseconds: 900));

    final firebaseUser = _authService.currentFirebaseUser;
    if (firebaseUser == null) {
      Get.offAllNamed(AppRoutes.login);
      return;
    }

    try {
      final profile = await _authService.fetchCurrentUserProfile();
      if (profile == null) {
        await _authService.logout();
        Get.offAllNamed(AppRoutes.login);
        return;
      }
      _goToDashboard(profile);
    } catch (_) {
      await _authService.logout();
      Get.offAllNamed(AppRoutes.login);
    }
  }

  void _goToDashboard(UserModel user) {
    switch (user.role) {
      case UserRole.superAdmin:
        Get.offAllNamed(AppRoutes.adminDashboard);
        break;
      case UserRole.vendor:
        Get.offAllNamed(AppRoutes.vendorDashboard);
        break;
      case UserRole.rider:
        Get.offAllNamed(AppRoutes.riderDashboard);
        break;
      case UserRole.customer:
        Get.offAllNamed(AppRoutes.customerHome);
        break;
    }
  }
}
