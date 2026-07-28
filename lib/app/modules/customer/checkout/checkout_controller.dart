import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/order_model.dart';
// ignore: unused_import
import '../../../../data/models/shop_model.dart';
import '../../../../data/models/user_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../data/services/order_service.dart';
import '../../../../data/services/shop_service.dart';
import '../cart/cart_controller.dart';
import '../order_tracking/order_tracking_view.dart';

class CheckoutController extends GetxController {
  final CartController cart = Get.find<CartController>();
  final OrderService _orderService = Get.find<OrderService>();
  final ShopService _shopService = Get.find<ShopService>();
  final AuthService _authService = Get.find<AuthService>();

  final addressCtrl = TextEditingController();
  final selectedPayment = PaymentMethod.cashOnDelivery.obs;
  final isLoading = false.obs;

  Future<void> placeOrder() async {
    if (addressCtrl.text.trim().isEmpty) {
      Get.snackbar('Address Required', 'Please enter a delivery address.');
      return;
    }
    if (cart.items.isEmpty || cart.shopId == null) {
      Get.snackbar('Cart Empty', 'Add items to your cart first.');
      return;
    }

    isLoading.value = true;
    try {
      final shop = await _shopService.streamShop(cart.shopId!).first;
      if (shop == null || shop.vendorId == null) {
        Get.snackbar('Error', 'This shop is not currently available.');
        return;
      }

      final profile = await _authService.fetchCurrentUserProfile();
      final customer = profile ?? UserModel(
        uid: _authService.currentFirebaseUser!.uid,
        name: 'Customer',
        email: '',
        phone: '',
        role: UserRole.customer,
      );

      final orderId = await _orderService.placeOrder(OrderModel(
        id: '',
        customerId: customer.uid,
        customerName: customer.name,
        shopId: shop.id,
        shopName: shop.name,
        vendorId: shop.vendorId!,
        items: cart.items.toList(),
        total: cart.total,
        paymentMethod: selectedPayment.value,
        deliveryAddress: addressCtrl.text.trim(),
      ));

      cart.clear();
      Get.offAll(() => OrderTrackingView(orderId: orderId));
    } catch (e) {
      Get.snackbar('Error', 'Could not place order: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    addressCtrl.dispose();
    super.onClose();
  }
}
