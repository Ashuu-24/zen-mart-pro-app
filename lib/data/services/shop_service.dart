import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/shop_model.dart';

class ShopService {
  final _db = FirebaseFirestore.instance;
  CollectionReference<Map<String, dynamic>> get _shops => _db.collection('shops');

  // Super Admin: create a shop (no vendor assigned yet)
  Future<String> createShop(ShopModel shop) async {
    final ref = await _shops.add(shop.toMap());
    return ref.id;
  }

  // Super Admin: assign an existing shop to a vendor
  Future<void> assignVendor(String shopId, String vendorUid) {
    return _shops.doc(shopId).update({'vendorId': vendorUid});
  }

  Future<void> updateShop(String shopId, Map<String, dynamic> data) {
    return _shops.doc(shopId).update(data);
  }

  Future<void> deleteShop(String shopId) => _shops.doc(shopId).delete();

  /// Real-time stream of every shop (Super Admin / Customer browsing).
  Stream<List<ShopModel>> streamAllShops() {
    return _shops.orderBy('createdAt', descending: true).snapshots().map(
        (snap) => snap.docs.map((d) => ShopModel.fromDoc(d)).toList());
  }

  /// Real-time stream of the single shop assigned to a vendor.
  Stream<ShopModel?> streamShopForVendor(String vendorUid) {
    return _shops.where('vendorId', isEqualTo: vendorUid).limit(1).snapshots().map(
        (snap) => snap.docs.isEmpty ? null : ShopModel.fromDoc(snap.docs.first));
  }

  Stream<ShopModel?> streamShop(String shopId) {
    return _shops.doc(shopId).snapshots().map((d) => d.exists ? ShopModel.fromDoc(d) : null);
  }

  /// Shops that have no vendor assigned yet (for the "assign" picker).
  Stream<List<ShopModel>> streamUnassignedShops() {
    return _shops.where('vendorId', isNull: true).snapshots().map(
        (snap) => snap.docs.map((d) => ShopModel.fromDoc(d)).toList());
  }
}
