import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/services/shop_service.dart';
import '../../../../utils/validators.dart';
import 'create_vendor_controller.dart';

class CreateVendorView extends GetView<CreateVendorController> {
  const CreateVendorView({super.key});

  @override
  Widget build(BuildContext context) {
    final shopService = Get.find<ShopService>();
    return Scaffold(
      appBar: AppBar(title: const Text('Create Vendor')),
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
                  decoration: const InputDecoration(labelText: 'Vendor Name', border: OutlineInputBorder()),
                  validator: (v) => Validators.required(v, field: 'Name'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: controller.emailCtrl,
                  decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                  validator: Validators.email,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: controller.phoneCtrl,
                  decoration: const InputDecoration(labelText: 'Phone', border: OutlineInputBorder()),
                  validator: Validators.phone,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: controller.passwordCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Temporary Password (share with vendor)', border: OutlineInputBorder()),
                  validator: Validators.password,
                ),
                const SizedBox(height: 16),
                const Text('Assign Shop', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                StreamBuilder(
                  stream: shopService.streamUnassignedShops(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return const CircularProgressIndicator();
                    final shops = snapshot.data!;
                    if (shops.isEmpty) {
                      return const Text('No unassigned shops. Create a shop first.',
                          style: TextStyle(color: Colors.grey));
                    }
                    return Obx(() => DropdownButtonFormField<String>(
                          value: controller.selectedShopId.value,
                          decoration: const InputDecoration(border: OutlineInputBorder()),
                          items: shops
                              .map((s) => DropdownMenuItem(value: s.id, child: Text(s.name)))
                              .toList(),
                          onChanged: (v) => controller.selectedShopId.value = v,
                        ));
                  },
                ),
                const SizedBox(height: 20),
                Obx(() => ElevatedButton(
                      onPressed: controller.isLoading.value ? null : controller.submit,
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: controller.isLoading.value
                          ? const SizedBox(
                              height: 20, width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Text('Create Vendor & Assign Shop'),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
