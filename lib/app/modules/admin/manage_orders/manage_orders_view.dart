import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/services/order_service.dart';

class ManageOrdersView extends StatelessWidget {
  const ManageOrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderService = Get.find<OrderService>();
    return Scaffold(
      appBar: AppBar(title: const Text('All Orders')),
      body: StreamBuilder<List<OrderModel>>(
        stream: orderService.streamAllOrders(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final orders = snapshot.data!;
          if (orders.isEmpty) return const Center(child: Text('No orders placed yet.'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final o = orders[i];
              return ListTile(
                title: Text('${o.shopName} — Rs. ${o.total.toStringAsFixed(0)}'),
                subtitle: Text('${o.customerName} · ${orderStatusLabel(o.status)}'),
                trailing: Text('#${o.id.substring(0, 6)}'),
              );
            },
          );
        },
      ),
    );
  }
}
