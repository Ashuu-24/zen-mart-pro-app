import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'otp_controller.dart';

class OtpView extends GetView<OtpController> {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify Phone Number')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('We sent a 6-digit code to ${controller.phone}'),
              const SizedBox(height: 20),
              TextField(
                controller: controller.otpCtrl,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, letterSpacing: 8),
                decoration: const InputDecoration(counterText: '', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 8),
              Obx(() => TextButton(
                    onPressed: controller.secondsRemaining.value == 0 ? controller.resend : null,
                    child: Text(controller.secondsRemaining.value == 0
                        ? 'Resend Code'
                        : 'Resend in ${controller.secondsRemaining.value}s'),
                  )),
              const SizedBox(height: 12),
              Obx(() => ElevatedButton(
                    onPressed: controller.isLoading.value ? null : controller.verify,
                    style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                    child: controller.isLoading.value
                        ? const SizedBox(
                            height: 20, width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Text('Verify'),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
