import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/shop_model.dart';
import '../../../data/services/auth_service.dart';
import '../../../data/services/shop_service.dart';
import '../../widgets/zenvyro_branding.dart';
import '../../routes/app_routes.dart';
import 'products/products_list_view.dart';
import 'orders/vendor_orders_view.dart';

class VendorDashboardView extends StatelessWidget {
  const VendorDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Get.find<AuthService>();
    final shopService = Get.find<ShopService>();
    final vendorUid = authService.currentFirebaseUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.logout();
              Get.offAllNamed(AppRoutes.login);
            },
          ),
        ],
      ),
      body: StreamBuilder<ShopModel?>(
        stream: shopService.streamShopForVendor(vendorUid),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final shop = snapshot.data;
          if (shop == null) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No shop has been assigned to your account yet.\nContact the Super Admin.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(shop.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text(shop.address, style: TextStyle(color: Colors.grey.shade600)),
                const SizedBox(height: 24),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.inventory_2_outlined),
                    title: const Text('Manage Products'),
                    subtitle: const Text('Add, edit, or remove items and update stock'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Get.to(() => ProductsListView(shopId: shop.id)),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.receipt_long_outlined),
                    title: const Text('Manage Orders'),
                    subtitle: const Text('Accept, prepare, and mark orders ready for pickup'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Get.to(() => VendorOrdersView(vendorId: vendorUid)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: const ZenvyroFooter(),
    );
  }
}
