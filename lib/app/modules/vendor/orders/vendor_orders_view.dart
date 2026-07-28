import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/services/order_service.dart';

class VendorOrdersView extends StatelessWidget {
  final String vendorId;
  const VendorOrdersView({super.key, required this.vendorId});

  // Defines the single "next" action a vendor can take for a given status.
  MapEntry<String, OrderStatus>? _nextAction(OrderStatus status) {
    switch (status) {
      case OrderStatus.placed:
        return const MapEntry('Confirm Order', OrderStatus.confirmed);
      case OrderStatus.confirmed:
        return const MapEntry('Start Preparing', OrderStatus.preparing);
      case OrderStatus.preparing:
        return const MapEntry('Mark Ready for Pickup', OrderStatus.readyForPickup);
      default:
        return null; // no vendor action once it's with a rider or finished
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderService = Get.find<OrderService>();
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: StreamBuilder<List<OrderModel>>(
        stream: orderService.streamVendorOrders(vendorId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final orders = snapshot.data!;
          if (orders.isEmpty) return const Center(child: Text('No orders yet.'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final o = orders[i];
              final next = _nextAction(o.status);
              return ListTile(
                title: Text('${o.customerName} · Rs. ${o.total.toStringAsFixed(0)}'),
                subtitle: Text(orderStatusLabel(o.status)),
                trailing: Wrap(
                  spacing: 8,
                  children: [
                    if (next != null)
                      ElevatedButton(
                        onPressed: () => orderService.updateStatus(o.id, next.value),
                        child: Text(next.key),
                      ),
                    if (o.status == OrderStatus.placed)
                      OutlinedButton(
                        onPressed: () => orderService.cancelOrder(o.id),
                        style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                        child: const Text('Reject'),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
