import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../data/services/order_service.dart';
import '../order_tracking/order_tracking_view.dart';

class OrderHistoryView extends StatelessWidget {
  const OrderHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderService = Get.find<OrderService>();
    final uid = Get.find<AuthService>().currentFirebaseUser!.uid;
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: StreamBuilder<List<OrderModel>>(
        stream: orderService.streamCustomerOrders(uid),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final orders = snapshot.data!;
          if (orders.isEmpty) return const Center(child: Text('You have no orders yet.'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final o = orders[i];
              return ListTile(
                title: Text('${o.shopName} · Rs. ${o.total.toStringAsFixed(0)}'),
                subtitle: Text(orderStatusLabel(o.status)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Get.to(() => OrderTrackingView(orderId: o.id)),
              );
            },
          );
        },
      ),
    );
  }
}
