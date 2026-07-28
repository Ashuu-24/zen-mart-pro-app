import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/shop_model.dart';
import '../../../../data/services/shop_service.dart';

class CreateShopController extends GetxController {
  final ShopService _shopService = Get.find<ShopService>();

  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final categoryCtrl = TextEditingController();
  final isLoading = false.obs;

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    try {
      await _shopService.createShop(ShopModel(
        id: '',
        name: nameCtrl.text.trim(),
        address: addressCtrl.text.trim(),
        categoryId: categoryCtrl.text.trim(),
      ));
      Get.back();
      Get.snackbar('Shop Created', '${nameCtrl.text.trim()} is ready to be assigned to a vendor.');
    } catch (e) {
      Get.snackbar('Error', 'Could not create shop: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    addressCtrl.dispose();
    categoryCtrl.dispose();
    super.onClose();
  }
}
