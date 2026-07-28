import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/auth_service.dart';
import '../../widgets/zenvyro_branding.dart';
import '../../routes/app_routes.dart';
import 'shops/shops_list_view.dart';
import 'cart/cart_view.dart';
import 'cart/cart_controller.dart';
import 'order_history/order_history_view.dart';
import 'help/help_support_view.dart';

class CustomerHomeView extends StatelessWidget {
  const CustomerHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zen Mart Pro'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            tooltip: 'Help & Support',
            onPressed: () => Get.to(() => const HelpSupportView()),
          ),
          IconButton(
            icon: const Icon(Icons.receipt_long_outlined),
            tooltip: 'My Orders',
            onPressed: () => Get.to(() => const OrderHistoryView()),
          ),
          Obx(() => Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart_outlined),
                    onPressed: () => Get.to(() => const CartView()),
                  ),
                  if (cart.itemCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: CircleAvatar(
                        radius: 8,
                        backgroundColor: Colors.red,
                        child: Text('${cart.itemCount}', style: const TextStyle(fontSize: 10, color: Colors.white)),
                      ),
                    ),
                ],
              )),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Get.find<AuthService>().logout();
              Get.offAllNamed(AppRoutes.login);
            },
          ),
        ],
      ),
      body: const ShopsListView(),
      bottomNavigationBar: const ZenvyroFooter(),
    );
  }
}
