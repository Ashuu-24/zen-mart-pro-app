import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/services/order_service.dart';
import '../../../routes/app_routes.dart';

const _timeline = [
  OrderStatus.placed,
  OrderStatus.confirmed,
  OrderStatus.preparing,
  OrderStatus.readyForPickup,
  OrderStatus.riderAssigned,
  OrderStatus.outForDelivery,
  OrderStatus.delivered,
];

/// Live order tracking — no manual refresh needed. Firestore's snapshots()
/// pushes every status change from Vendor/Rider actions straight to this
/// screen in real time.
class OrderTrackingView extends StatelessWidget {
  final String orderId;
  const OrderTrackingView({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final orderService = Get.find<OrderService>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Order'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.home_outlined),
            onPressed: () => Get.offAllNamed(AppRoutes.customerHome),
          ),
        ],
      ),
      body: StreamBuilder<OrderModel?>(
        stream: orderService.streamSingleOrder(orderId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final order = snapshot.data;
          if (order == null) return const Center(child: Text('Order not found.'));

          if (order.status == OrderStatus.cancelled) {
            return const Center(
              child: Text('This order was cancelled.', style: TextStyle(fontSize: 18, color: Colors.red)),
            );
          }

          final currentIndex = _timeline.indexOf(order.status);
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(order.shopName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text('Order #${order.id.substring(0, 6)} · Rs. ${order.total.toStringAsFixed(0)}'),
                const SizedBox(height: 24),
                Expanded(
                  child: ListView.builder(
                    itemCount: _timeline.length,
                    itemBuilder: (context, i) {
                      final step = _timeline[i];
                      final reached = i <= currentIndex;
                      return Row(
                        children: [
                          Column(
                            children: [
                              Icon(
                                reached ? Icons.check_circle : Icons.radio_button_unchecked,
                                color: reached ? Colors.green : Colors.grey.shade400,
                              ),
                              if (i != _timeline.length - 1)
                                Container(width: 2, height: 32, color: reached ? Colors.green : Colors.grey.shade300),
                            ],
                          ),
                          const SizedBox(width: 12),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 24),
                            child: Text(
                              orderStatusLabel(step),
                              style: TextStyle(
                                fontWeight: reached ? FontWeight.bold : FontWeight.normal,
                                color: reached ? Colors.black : Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
