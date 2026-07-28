import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order_model.dart';

/// Central order pipeline. Every role reads/writes through this one service,
/// which is what gives us "real time sync" — Firestore snapshots() push
/// updates to every listening role instantly, no manual refresh needed.
class OrderService {
  final _db = FirebaseFirestore.instance;
  CollectionReference<Map<String, dynamic>> get _orders => _db.collection('orders');

  Future<String> placeOrder(OrderModel order) async {
    final ref = await _orders.add(order.toMap());
    return ref.id;
  }

  Future<void> updateStatus(String orderId, OrderStatus status) {
    return _orders.doc(orderId).update({'status': status.name});
  }

  /// Rider accepts a "Ready for Pickup" order.
  Future<void> assignRider(String orderId, String riderUid) {
    return _orders.doc(orderId).update({
      'riderId': riderUid,
      'status': OrderStatus.riderAssigned.name,
    });
  }

  Future<void> cancelOrder(String orderId) {
    return _orders.doc(orderId).update({'status': OrderStatus.cancelled.name});
  }

  // ---- Customer streams ----
  Stream<List<OrderModel>> streamCustomerOrders(String customerId) {
    return _orders
        .where('customerId', isEqualTo: customerId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => OrderModel.fromDoc(d)).toList());
  }

  Stream<OrderModel?> streamSingleOrder(String orderId) {
    return _orders.doc(orderId).snapshots().map((d) => d.exists ? OrderModel.fromDoc(d) : null);
  }

  // ---- Vendor streams ----
  Stream<List<OrderModel>> streamVendorOrders(String vendorId) {
    return _orders
        .where('vendorId', isEqualTo: vendorId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => OrderModel.fromDoc(d)).toList());
  }

  // ---- Rider streams ----
  /// Orders a vendor has marked ready, waiting for any rider to accept.
  Stream<List<OrderModel>> streamAvailableForRiders() {
    return _orders
        .where('status', isEqualTo: OrderStatus.readyForPickup.name)
        .snapshots()
        .map((s) => s.docs.map((d) => OrderModel.fromDoc(d)).toList());
  }

  Stream<List<OrderModel>> streamRiderActiveDeliveries(String riderId) {
    return _orders
        .where('riderId', isEqualTo: riderId)
        .where('status', whereIn: [
          OrderStatus.riderAssigned.name,
          OrderStatus.outForDelivery.name,
        ])
        .snapshots()
        .map((s) => s.docs.map((d) => OrderModel.fromDoc(d)).toList());
  }

  Stream<List<OrderModel>> streamRiderCompletedDeliveries(String riderId) {
    return _orders
        .where('riderId', isEqualTo: riderId)
        .where('status', isEqualTo: OrderStatus.delivered.name)
        .snapshots()
        .map((s) => s.docs.map((d) => OrderModel.fromDoc(d)).toList());
  }

  // ---- Super Admin ----
  Stream<List<OrderModel>> streamAllOrders() {
    return _orders.orderBy('createdAt', descending: true).snapshots().map(
        (s) => s.docs.map((d) => OrderModel.fromDoc(d)).toList());
  }
}
