import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/user_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../data/services/shop_service.dart';

/// Super Admin creates a Vendor account AND assigns it to one of the
/// unassigned shops, in one step — matching "Vendors cannot create their
/// own shops" from the spec.
class CreateVendorController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  final ShopService _shopService = Get.find<ShopService>();

  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passwordCtrl = TextEditingController(text: 'Zenvyro@123'); // sensible temp default, admin can edit

  final selectedShopId = RxnString();
  final isLoading = false.obs;

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;
    if (selectedShopId.value == null) {
      Get.snackbar('Select a Shop', 'Choose an unassigned shop for this vendor.');
      return;
    }
    isLoading.value = true;
    try {
      final vendor = await _authService.createStaffAccount(
        name: nameCtrl.text,
        email: emailCtrl.text,
        phone: phoneCtrl.text,
        temporaryPassword: passwordCtrl.text,
        role: UserRole.vendor,
        shopId: selectedShopId.value,
      );
      await _shopService.assignVendor(selectedShopId.value!, vendor.uid);

      Get.back();
      Get.snackbar(
        'Vendor Created',
        'Share these credentials with ${vendor.name}:\nEmail: ${vendor.email}\nPassword: ${passwordCtrl.text}',
        duration: const Duration(seconds: 8),
      );
    } catch (e) {
      Get.snackbar('Error', 'Could not create vendor: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passwordCtrl.dispose();
    super.onClose();
  }
}
