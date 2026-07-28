import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/services/auth_service.dart';
import '../../../routes/app_routes.dart';

class OtpController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  late final String phone;
  final otpCtrl = TextEditingController();
  final isLoading = false.obs;
  final isSending = false.obs;
  final secondsRemaining = 60.obs;
  String? _verificationId;

  @override
  void onInit() {
    super.onInit();
    phone = (Get.arguments as Map?)?['phone'] ?? '';
    _sendCode();
  }

  Future<void> _sendCode() async {
    isSending.value = true;
    await _authService.sendOtp(
      phoneNumber: phone,
      onCodeSent: (id) {
        _verificationId = id;
        isSending.value = false;
        _startTimer();
      },
      onFailed: (e) {
        isSending.value = false;
        Get.snackbar('OTP Error', e.message ?? 'Could not send code.',
            snackPosition: SnackPosition.BOTTOM);
      },
      onAutoVerified: (credential) async {
        // Android auto-retrieval: sign in automatically without user typing code.
        await FirebaseAuth.instance.signInWithCredential(credential);
        Get.offAllNamed(AppRoutes.customerHome);
      },
    );
  }

  void _startTimer() {
    secondsRemaining.value = 60;
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
        return true;
      }
      return false;
    });
  }

  Future<void> resend() async {
    if (secondsRemaining.value > 0) return;
    await _sendCode();
  }

  Future<void> verify() async {
    if (_verificationId == null || otpCtrl.text.trim().length != 6) {
      Get.snackbar('Invalid Code', 'Enter the 6-digit code sent to your phone.',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    isLoading.value = true;
    try {
      await _authService.confirmOtp(
        verificationId: _verificationId!,
        smsCode: otpCtrl.text.trim(),
      );
      Get.offAllNamed(AppRoutes.customerHome);
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Verification Failed', e.message ?? 'Invalid code.',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    otpCtrl.dispose();
    super.onClose();
  }
}
