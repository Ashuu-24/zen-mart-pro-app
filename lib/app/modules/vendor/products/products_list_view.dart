import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/product_model.dart';
import '../../../../data/services/product_service.dart';
import 'product_form_controller.dart';
import 'product_form_view.dart';

class ProductsListView extends StatelessWidget {
  final String shopId;
  const ProductsListView({super.key, required this.shopId});

  @override
  Widget build(BuildContext context) {
    final productService = Get.find<ProductService>();
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
        onPressed: () {
          Get.put(ProductFormController());
          Get.to(() => const ProductFormView(), arguments: {'shopId': shopId});
        },
      ),
      body: StreamBuilder<List<ProductModel>>(
        stream: productService.streamProducts(shopId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final products = snapshot.data!;
          if (products.isEmpty) {
            return const Center(child: Text('No products yet. Tap "Add Product" to add one.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: products.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final p = products[i];
              return ListTile(
                title: Text(p.name),
                subtitle: Text('Rs. ${p.price.toStringAsFixed(0)} · Stock: ${p.stock} · ${p.categoryId}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () {
                        Get.delete<ProductFormController>(force: true);
                        Get.put(ProductFormController());
                        Get.to(() => const ProductFormView(), arguments: {'shopId': shopId, 'product': p});
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => productService.deleteProduct(shopId, p.id),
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
