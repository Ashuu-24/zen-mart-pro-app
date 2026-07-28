import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../data/models/user_model.dart';
import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  final isLoading = false.obs;
  final obscurePassword = true.obs;

  void togglePasswordVisibility() => obscurePassword.value = !obscurePassword.value;

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    try {
      final user = await _authService.login(
        email: emailCtrl.text,
        password: passwordCtrl.text,
      );
      _goToDashboard(user);
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Login Failed', _friendlyError(e.code, e.message),
          snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('Login Failed', 'Something went wrong. Please try again.',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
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

  String _friendlyError(String code, String? message) {
    switch (code) {
      case 'user-not-found':
        return 'No account found with that email.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'user-disabled':
        return message ?? 'This account has been deactivated.';
      case 'user-record-missing':
        return message ?? 'No profile found. Contact Super Admin.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait and try again.';
      default:
        return message ?? 'Login failed. Please try again.';
    }
  }

  @override
  void onClose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.onClose();
  }
}
