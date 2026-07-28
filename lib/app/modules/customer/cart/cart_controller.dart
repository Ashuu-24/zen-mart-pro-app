import 'package:get/get.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/models/product_model.dart';

/// Registered permanent (Get.put(..., permanent: true)) so the cart survives
/// navigation between shop browsing, product detail, and checkout screens.
class CartController extends GetxController {
  final items = <OrderItem>[].obs;
  String? shopId;
  String? shopName;

  double get total => items.fold(0.0, (sum, i) => sum + i.subtotal);
  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);

  void addProduct(ProductModel product, {int quantity = 1}) {
    // Enforce single-shop cart: switching shops clears the previous cart,
    // matching how most marketplace apps behave (one vendor per order).
    if (shopId != null && shopId != product.shopId) {
      items.clear();
    }
    shopId = product.shopId;

    final existingIndex = items.indexWhere((i) => i.productId == product.id);
    if (existingIndex >= 0) {
      final existing = items[existingIndex];
      items[existingIndex] = OrderItem(
        productId: existing.productId,
        name: existing.name,
        price: existing.price,
        quantity: existing.quantity + quantity,
      );
    } else {
      items.add(OrderItem(
        productId: product.id,
        name: product.name,
        price: product.price,
        quantity: quantity,
      ));
    }
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeItem(productId);
      return;
    }
    final index = items.indexWhere((i) => i.productId == productId);
    if (index >= 0) {
      final existing = items[index];
      items[index] = OrderItem(
        productId: existing.productId,
        name: existing.name,
        price: existing.price,
        quantity: quantity,
      );
    }
  }

  void removeItem(String productId) {
    items.removeWhere((i) => i.productId == productId);
    if (items.isEmpty) shopId = null;
  }

  void clear() {
    items.clear();
    shopId = null;
    shopName = null;
  }
}
