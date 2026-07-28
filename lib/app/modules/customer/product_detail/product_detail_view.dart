import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/product_model.dart';
import '../cart/cart_controller.dart';

class ProductDetailView extends StatefulWidget {
  final ProductModel product;
  const ProductDetailView({super.key, required this.product});

  @override
  State<ProductDetailView> createState() => _ProductDetailViewState();
}

class _ProductDetailViewState extends State<ProductDetailView> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    final p = widget.product;
    return Scaffold(
      appBar: AppBar(title: Text(p.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(p.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Rs. ${p.price.toStringAsFixed(0)}', style: TextStyle(fontSize: 18, color: Theme.of(context).colorScheme.primary)),
            const SizedBox(height: 16),
            Text(p.description.isEmpty ? 'No description provided.' : p.description),
            const SizedBox(height: 8),
            Text('${p.stock} in stock', style: TextStyle(color: Colors.grey.shade600)),
            const Spacer(),
            Row(
              children: [
                IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () {
                  if (quantity > 1) setState(() => quantity--);
                }),
                Text('$quantity', style: const TextStyle(fontSize: 18)),
                IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () {
                  if (quantity < p.stock) setState(() => quantity++);
                }),
                const Spacer(),
                ElevatedButton(
                  onPressed: () {
                    cart.addProduct(p, quantity: quantity);
                    Get.snackbar('Added to Cart', '${p.name} x$quantity added.');
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16)),
                  child: const Text('Add to Cart'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
