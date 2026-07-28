import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/validators.dart';
import 'product_form_controller.dart';

class ProductFormView extends GetView<ProductFormController> {
  const ProductFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(controller.editing == null ? 'Add Product' : 'Edit Product')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: controller.nameCtrl,
                  decoration: const InputDecoration(labelText: 'Product Name', border: OutlineInputBorder()),
                  validator: (v) => Validators.required(v, field: 'Name'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: controller.descCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: controller.priceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Price', border: OutlineInputBorder()),
                  validator: (v) => (v == null || double.tryParse(v) == null) ? 'Enter a valid price' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: controller.stockCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Stock Quantity', border: OutlineInputBorder()),
                  validator: (v) => (v == null || int.tryParse(v) == null) ? 'Enter a valid quantity' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: controller.categoryCtrl,
                  decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                  validator: (v) => Validators.required(v, field: 'Category'),
                ),
                const SizedBox(height: 20),
                Obx(() => ElevatedButton(
                      onPressed: controller.isLoading.value ? null : controller.submit,
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: controller.isLoading.value
                          ? const SizedBox(
                              height: 20, width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : Text(controller.editing == null ? 'Add Product' : 'Save Changes'),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
