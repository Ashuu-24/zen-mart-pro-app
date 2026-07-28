import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/user_model.dart';
import '../../../../data/services/auth_service.dart';

class CreateRiderController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passwordCtrl = TextEditingController(text: 'Zenvyro@123');
  final vehicleCtrl = TextEditingController(text: 'Motorbike');
  final isLoading = false.obs;

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    try {
      final rider = await _authService.createStaffAccount(
        name: nameCtrl.text,
        email: emailCtrl.text,
        phone: phoneCtrl.text,
        temporaryPassword: passwordCtrl.text,
        role: UserRole.rider,
        vehicleType: vehicleCtrl.text.trim(),
      );
      Get.back();
      Get.snackbar(
        'Rider Created',
        'Share these credentials with ${rider.name}:\nEmail: ${rider.email}\nPassword: ${passwordCtrl.text}',
        duration: const Duration(seconds: 8),
      );
    } catch (e) {
      Get.snackbar('Error', 'Could not create rider: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passwordCtrl.dispose();
    vehicleCtrl.dispose();
    super.onClose();
  }
}
