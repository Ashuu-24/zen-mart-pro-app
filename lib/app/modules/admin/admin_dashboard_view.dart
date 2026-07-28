import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/auth_service.dart';
import '../../widgets/zenvyro_branding.dart';
import '../../routes/app_routes.dart';
import 'create_vendor/create_vendor_controller.dart';
import 'create_vendor/create_vendor_view.dart';
import 'create_shop/create_shop_controller.dart';
import 'create_shop/create_shop_view.dart';
import 'manage_shops/manage_shops_view.dart';
import 'manage_riders/manage_riders_view.dart';
import 'manage_customers/manage_customers_view.dart';
import 'manage_categories/manage_categories_view.dart';
import 'manage_orders/manage_orders_view.dart';
import 'complaints/complaints_view.dart';

class _AdminTile {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  _AdminTile(this.label, this.icon, this.onTap);
}

class AdminDashboardView extends StatelessWidget {
  const AdminDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final tiles = <_AdminTile>[
      _AdminTile('Create Shop', Icons.add_business, () {
        Get.put(CreateShopController());
        Get.to(() => const CreateShopView());
      }),
      _AdminTile('Create Vendor', Icons.storefront, () {
        Get.put(CreateVendorController());
        Get.to(() => const CreateVendorView());
      }),
      _AdminTile('All Shops', Icons.store, () => Get.to(() => const ManageShopsView())),
      _AdminTile('Manage Riders', Icons.two_wheeler, () => Get.to(() => const ManageRidersView())),
      _AdminTile('Manage Customers', Icons.people, () => Get.to(() => const ManageCustomersView())),
      _AdminTile('Categories', Icons.category, () => Get.to(() => const ManageCategoriesView())),
      _AdminTile('All Orders', Icons.receipt_long, () => Get.to(() => const ManageOrdersView())),
      _AdminTile('Complaints', Icons.report_problem, () => Get.to(() => const ComplaintsView())),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Super Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Log out',
            onPressed: () async {
              await Get.find<AuthService>().logout();
              Get.offAllNamed(AppRoutes.login);
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.3,
        ),
        itemCount: tiles.length,
        itemBuilder: (context, i) {
          final t = tiles[i];
          return Card(
            elevation: 1,
            child: InkWell(
              onTap: t.onTap,
              borderRadius: BorderRadius.circular(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(t.icon, size: 32, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(height: 8),
                  Text(t.label, textAlign: TextAlign.center),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const ZenvyroFooter(),
    );
  }
}
