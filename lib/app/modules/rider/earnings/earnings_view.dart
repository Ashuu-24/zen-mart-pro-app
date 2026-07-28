import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../data/services/order_service.dart';

/// Flat delivery fee per completed order — a simple, transparent earnings
/// model appropriate for a course project (swap for a real fee schedule
/// later, e.g. distance-based).
const double kDeliveryFee = 150.0;

class EarningsView extends StatelessWidget {
  const EarningsView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderService = Get.find<OrderService>();
    final riderUid = Get.find<AuthService>().currentFirebaseUser!.uid;
    return Scaffold(
      appBar: AppBar(title: const Text('Earnings')),
      body: StreamBuilder<List<OrderModel>>(
        stream: orderService.streamRiderCompletedDeliveries(riderUid),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final delivered = snapshot.data!;
          final totalEarnings = delivered.length * kDeliveryFee;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(24),
                child: Card(
                  color: Theme.of(context).colorScheme.primary,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text('Total Earnings', style: TextStyle(color: Colors.white70)),
                        const SizedBox(height: 8),
                        Text('Rs. ${totalEarnings.toStringAsFixed(0)}',
                            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('${delivered.length} deliveries completed', style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: delivered.isEmpty
                    ? const Center(child: Text('No completed deliveries yet.'))
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: delivered.length,
                        separatorBuilder: (_, __) => const Divider(),
                        itemBuilder: (context, i) {
                          final o = delivered[i];
                          return ListTile(
                            title: Text(o.shopName),
                            subtitle: Text(o.customerName),
                            trailing: Text('+Rs. ${kDeliveryFee.toStringAsFixed(0)}',
                                style: const TextStyle(color: Colors.green)),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
