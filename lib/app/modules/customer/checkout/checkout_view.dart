import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/order_model.dart';
import 'checkout_controller.dart';

class CheckoutView extends StatelessWidget {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CheckoutController());
    final controller = Get.find<CheckoutController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Obx(() => Text('Total: Rs. ${controller.cart.total.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
            const SizedBox(height: 20),
            TextField(
              controller: controller.addressCtrl,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Delivery Address', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            const Text('Payment Method', style: TextStyle(fontWeight: FontWeight.bold)),
            Obx(() => Column(
                  children: PaymentMethod.values.map((m) {
                    return RadioListTile<PaymentMethod>(
                      value: m,
                      groupValue: controller.selectedPayment.value,
                      title: Text(_label(m)),
                      onChanged: (v) => controller.selectedPayment.value = v!,
                    );
                  }).toList(),
                )),
            const Spacer(),
            Obx(() => ElevatedButton(
                  onPressed: controller.isLoading.value ? null : controller.placeOrder,
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                  child: controller.isLoading.value
                      ? const SizedBox(
                          height: 20, width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Text('Place Order'),
                )),
          ],
        ),
      ),
    );
  }

  String _label(PaymentMethod m) {
    switch (m) {
      case PaymentMethod.cashOnDelivery:
        return 'Cash on Delivery';
      case PaymentMethod.card:
        return 'Credit / Debit Card';
      case PaymentMethod.wallet:
        return 'Wallet';
    }
  }
}
