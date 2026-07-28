import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../data/services/order_service.dart';

class AvailableOrdersView extends StatelessWidget {
  const AvailableOrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderService = Get.find<OrderService>();
    final riderUid = Get.find<AuthService>().currentFirebaseUser!.uid;
    return Scaffold(
      appBar: AppBar(title: const Text('Available Deliveries')),
      body: StreamBuilder<List<OrderModel>>(
        stream: orderService.streamAvailableForRiders(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final orders = snapshot.data!;
          if (orders.isEmpty) {
            return const Center(child: Text('No deliveries ready for pickup right now.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final o = orders[i];
              return ListTile(
                title: Text('${o.shopName} → ${o.customerName}'),
                subtitle: Text('${o.deliveryAddress}\nRs. ${o.total.toStringAsFixed(0)}'),
                isThreeLine: true,
                trailing: ElevatedButton(
                  onPressed: () => orderService.assignRider(o.id, riderUid),
                  child: const Text('Accept'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
