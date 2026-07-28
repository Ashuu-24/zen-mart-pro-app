import 'package:cloud_firestore/cloud_firestore.dart';

/// Full order lifecycle, matching the spec:
/// placed -> confirmed -> preparing -> readyForPickup -> riderAssigned
/// -> outForDelivery -> delivered  (or cancelled at any point before delivery)
enum OrderStatus {
  placed,
  confirmed,
  preparing,
  readyForPickup,
  riderAssigned,
  outForDelivery,
  delivered,
  cancelled,
}

OrderStatus orderStatusFromString(String value) {
  return OrderStatus.values.firstWhere(
    (e) => e.name == value,
    orElse: () => OrderStatus.placed,
  );
}

String orderStatusLabel(OrderStatus status) {
  switch (status) {
    case OrderStatus.placed:
      return 'Order Placed';
    case OrderStatus.confirmed:
      return 'Order Confirmed';
    case OrderStatus.preparing:
      return 'Preparing';
    case OrderStatus.readyForPickup:
      return 'Ready for Pickup';
    case OrderStatus.riderAssigned:
      return 'Rider Assigned';
    case OrderStatus.outForDelivery:
      return 'Out for Delivery';
    case OrderStatus.delivered:
      return 'Delivered';
    case OrderStatus.cancelled:
      return 'Cancelled';
  }
}

enum PaymentMethod { cashOnDelivery, card, wallet }

class OrderItem {
  final String productId;
  final String name;
  final double price;
  final int quantity;

  OrderItem({required this.productId, required this.name, required this.price, required this.quantity});

  Map<String, dynamic> toMap() =>
      {'productId': productId, 'name': name, 'price': price, 'quantity': quantity};

  factory OrderItem.fromMap(Map<String, dynamic> m) => OrderItem(
        productId: m['productId'] ?? '',
        name: m['name'] ?? '',
        price: (m['price'] as num?)?.toDouble() ?? 0.0,
        quantity: (m['quantity'] as num?)?.toInt() ?? 1,
      );

  double get subtotal => price * quantity;
}

class OrderModel {
  final String id;
  final String customerId;
  final String customerName;
  final String shopId;
  final String shopName;
  final String vendorId;
  final String? riderId;
  final List<OrderItem> items;
  final double total;
  final OrderStatus status;
  final PaymentMethod paymentMethod;
  final String deliveryAddress;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.shopId,
    required this.shopName,
    required this.vendorId,
    this.riderId,
    required this.items,
    required this.total,
    this.status = OrderStatus.placed,
    this.paymentMethod = PaymentMethod.cashOnDelivery,
    required this.deliveryAddress,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
        'customerId': customerId,
        'customerName': customerName,
        'shopId': shopId,
        'shopName': shopName,
        'vendorId': vendorId,
        'riderId': riderId,
        'items': items.map((e) => e.toMap()).toList(),
        'total': total,
        'status': status.name,
        'paymentMethod': paymentMethod.name,
        'deliveryAddress': deliveryAddress,
        'createdAt': createdAt,
      };

  factory OrderModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};
    return OrderModel(
      id: doc.id,
      customerId: d['customerId'] ?? '',
      customerName: d['customerName'] ?? '',
      shopId: d['shopId'] ?? '',
      shopName: d['shopName'] ?? '',
      vendorId: d['vendorId'] ?? '',
      riderId: d['riderId'],
      items: ((d['items'] as List?) ?? []).map((e) => OrderItem.fromMap(e as Map<String, dynamic>)).toList(),
      total: (d['total'] as num?)?.toDouble() ?? 0.0,
      status: orderStatusFromString(d['status'] ?? 'placed'),
      paymentMethod: PaymentMethod.values.firstWhere(
        (e) => e.name == d['paymentMethod'],
        orElse: () => PaymentMethod.cashOnDelivery,
      ),
      deliveryAddress: d['deliveryAddress'] ?? '',
      createdAt: (d['createdAt'] is Timestamp) ? (d['createdAt'] as Timestamp).toDate() : DateTime.now(),
    );
  }
}
