import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/product_model.dart';
import '../../../../data/services/product_service.dart';

/// Handles both Add and Edit — pass an existing [ProductModel] via
/// Get.arguments to edit, or leave null to create a new one.
class ProductFormController extends GetxController {
  final ProductService _productService = Get.find<ProductService>();
  late final String shopId;
  ProductModel? editing;

  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final stockCtrl = TextEditingController();
  final categoryCtrl = TextEditingController();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map?;
    shopId = args?['shopId'];
    editing = args?['product'];
    if (editing != null) {
      nameCtrl.text = editing!.name;
      descCtrl.text = editing!.description;
      priceCtrl.text = editing!.price.toString();
      stockCtrl.text = editing!.stock.toString();
      categoryCtrl.text = editing!.categoryId;
    }
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    try {
      if (editing == null) {
        await _productService.addProduct(ProductModel(
          id: '',
          shopId: shopId,
          name: nameCtrl.text.trim(),
          description: descCtrl.text.trim(),
          price: double.parse(priceCtrl.text),
          stock: int.parse(stockCtrl.text),
          categoryId: categoryCtrl.text.trim(),
        ));
      } else {
        await _productService.updateProduct(shopId, editing!.id, {
          'name': nameCtrl.text.trim(),
          'description': descCtrl.text.trim(),
          'price': double.parse(priceCtrl.text),
          'stock': int.parse(stockCtrl.text),
          'categoryId': categoryCtrl.text.trim(),
        });
      }
      Get.back();
    } catch (e) {
      Get.snackbar('Error', 'Could not save product: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    descCtrl.dispose();
    priceCtrl.dispose();
    stockCtrl.dispose();
    categoryCtrl.dispose();
    super.onClose();
  }
}
