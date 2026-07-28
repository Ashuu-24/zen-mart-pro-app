import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/validators.dart';
import 'create_shop_controller.dart';

class CreateShopView extends GetView<CreateShopController> {
  const CreateShopView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Shop')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: controller.nameCtrl,
                decoration: const InputDecoration(labelText: 'Shop Name', border: OutlineInputBorder()),
                validator: (v) => Validators.required(v, field: 'Shop name'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller.addressCtrl,
                decoration: const InputDecoration(labelText: 'Address', border: OutlineInputBorder()),
                validator: (v) => Validators.required(v, field: 'Address'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller.categoryCtrl,
                decoration: const InputDecoration(
                    labelText: 'Category (e.g. Food, Grocery, Electronics)', border: OutlineInputBorder()),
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
                        : const Text('Create Shop'),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
