import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/product_model.dart';
import '../../../../data/models/shop_model.dart';
import '../../../../data/services/product_service.dart';
import '../product_detail/product_detail_view.dart';
import '../cart/cart_view.dart';
import '../cart/cart_controller.dart';

class ShopProductsView extends StatelessWidget {
  final ShopModel shop;
  const ShopProductsView({super.key, required this.shop});

  @override
  Widget build(BuildContext context) {
    final productService = Get.find<ProductService>();
    final cart = Get.find<CartController>();
    return Scaffold(
      appBar: AppBar(
        title: Text(shop.name),
        actions: [
          Obx(() => Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(icon: const Icon(Icons.shopping_cart_outlined), onPressed: () => Get.to(() => const CartView())),
                  if (cart.itemCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: CircleAvatar(radius: 8, backgroundColor: Colors.red, child: Text('${cart.itemCount}', style: const TextStyle(fontSize: 10, color: Colors.white))),
                    ),
                ],
              )),
        ],
      ),
      body: StreamBuilder<List<ProductModel>>(
        stream: productService.streamProducts(shop.id),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final products = snapshot.data!.where((p) => p.isAvailable && p.stock > 0).toList();
          if (products.isEmpty) return const Center(child: Text('No products available right now.'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: products.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final p = products[i];
              return ListTile(
                title: Text(p.name),
                subtitle: Text('Rs. ${p.price.toStringAsFixed(0)} · ${p.stock} in stock'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Get.to(() => ProductDetailView(product: p)),
              );
            },
          );
        },
      ),
    );
  }
}
