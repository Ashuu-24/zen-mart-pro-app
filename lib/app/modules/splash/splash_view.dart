import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/zenvyro_branding.dart';
import 'splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Zen Mart Pro',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Multi-Vendor Marketplace',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(),
            const Spacer(),
            // Branding requirement: Zenvyro Labs logo + "Powered by" text
            const ZenvyroBranding(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
