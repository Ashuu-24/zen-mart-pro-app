import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../data/services/order_service.dart';

class ActiveDeliveryView extends StatelessWidget {
  const ActiveDeliveryView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderService = Get.find<OrderService>();
    final riderUid = Get.find<AuthService>().currentFirebaseUser!.uid;
    return Scaffold(
      appBar: AppBar(title: const Text('Active Deliveries')),
      body: StreamBuilder<List<OrderModel>>(
        stream: orderService.streamRiderActiveDeliveries(riderUid),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final orders = snapshot.data!;
          if (orders.isEmpty) return const Center(child: Text('No active deliveries. Accept one from Available Deliveries.'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final o = orders[i];
              return ListTile(
                title: Text('${o.shopName} → ${o.customerName}'),
                subtitle: Text('${o.deliveryAddress}\n${orderStatusLabel(o.status)}'),
                isThreeLine: true,
                trailing: o.status == OrderStatus.riderAssigned
                    ? ElevatedButton(
                        onPressed: () => orderService.updateStatus(o.id, OrderStatus.outForDelivery),
                        child: const Text('Picked Up'),
                      )
                    : ElevatedButton(
                        onPressed: () => orderService.updateStatus(o.id, OrderStatus.delivered),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                        child: const Text('Delivered'),
                      ),
              );
            },
          );
        },
      ),
    );
  }
}
