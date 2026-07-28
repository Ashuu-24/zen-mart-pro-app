import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/shop_model.dart';
import '../../../../data/services/shop_service.dart';
import 'shop_products_view.dart';

class ShopsListView extends StatelessWidget {
  const ShopsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final shopService = Get.find<ShopService>();
    return StreamBuilder<List<ShopModel>>(
      stream: shopService.streamAllShops(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final shops = snapshot.data!.where((s) => s.isActive && s.vendorId != null).toList();
        if (shops.isEmpty) return const Center(child: Text('No shops available yet.'));
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: shops.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (context, i) {
            final s = shops[i];
            return ListTile(
              leading: const CircleAvatar(child: Icon(Icons.storefront)),
              title: Text(s.name),
              subtitle: Text('${s.categoryId} · ${s.address}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, size: 16, color: Colors.amber),
                  Text(s.rating.toStringAsFixed(1)),
                ],
              ),
              onTap: () => Get.to(() => ShopProductsView(shop: s)),
            );
          },
        );
      },
    );
  }
}
