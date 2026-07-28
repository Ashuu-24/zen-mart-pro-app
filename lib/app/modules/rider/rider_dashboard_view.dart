import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/auth_service.dart';
import '../../widgets/zenvyro_branding.dart';
import '../../routes/app_routes.dart';
import 'available_orders/available_orders_view.dart';
import 'active_delivery/active_delivery_view.dart';
import 'earnings/earnings_view.dart';

class RiderDashboardView extends StatelessWidget {
  const RiderDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rider Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Get.find<AuthService>().logout();
              Get.offAllNamed(AppRoutes.login);
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.local_shipping_outlined),
              title: const Text('Available Deliveries'),
              subtitle: const Text('Orders ready for pickup near you'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Get.to(() => const AvailableOrdersView()),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.pedal_bike_outlined),
              title: const Text('Active Delivery'),
              subtitle: const Text('Orders you have accepted'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Get.to(() => const ActiveDeliveryView()),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.attach_money),
              title: const Text('Earnings'),
              subtitle: const Text('Your delivery history & earnings'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Get.to(() => const EarningsView()),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const ZenvyroFooter(),
    );
  }
}
