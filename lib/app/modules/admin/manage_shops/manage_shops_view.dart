import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/shop_model.dart';
import '../../../../data/services/shop_service.dart';
import '../create_shop/create_shop_controller.dart';
import '../create_shop/create_shop_view.dart';

class ManageShopsView extends StatelessWidget {
  const ManageShopsView({super.key});

  @override
  Widget build(BuildContext context) {
    final shopService = Get.find<ShopService>();
    return Scaffold(
      appBar: AppBar(title: const Text('All Shops')),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('New Shop'),
        onPressed: () {
          Get.put(CreateShopController());
          Get.to(() => const CreateShopView());
        },
      ),
      body: StreamBuilder<List<ShopModel>>(
        stream: shopService.streamAllShops(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final shops = snapshot.data!;
          if (shops.isEmpty) return const Center(child: Text('No shops yet. Tap "New Shop" to add one.'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: shops.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final s = shops[i];
              return ListTile(
                leading: const Icon(Icons.storefront),
                title: Text(s.name),
                subtitle: Text('${s.categoryId} · ${s.address}'),
                trailing: Chip(
                  label: Text(s.vendorId == null ? 'Unassigned' : 'Assigned'),
                  backgroundColor: s.vendorId == null ? Colors.orange.shade100 : Colors.green.shade100,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
