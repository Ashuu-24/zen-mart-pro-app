import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class ProductService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _products(String shopId) =>
      _db.collection('shops').doc(shopId).collection('products');

  Future<String> addProduct(ProductModel p) async {
    final ref = await _products(p.shopId).add(p.toMap());
    return ref.id;
  }

  Future<void> updateProduct(String shopId, String productId, Map<String, dynamic> data) {
    return _products(shopId).doc(productId).update(data);
  }

  Future<void> updateStock(String shopId, String productId, int newStock) {
    return _products(shopId).doc(productId).update({'stock': newStock});
  }

  Future<void> deleteProduct(String shopId, String productId) {
    return _products(shopId).doc(productId).delete();
  }

  Stream<List<ProductModel>> streamProducts(String shopId) {
    return _products(shopId).orderBy('createdAt', descending: true).snapshots().map(
        (snap) => snap.docs.map((d) => ProductModel.fromDoc(d)).toList());
  }

  Future<ProductModel?> getProduct(String shopId, String productId) async {
    final doc = await _products(shopId).doc(productId).get();
    return doc.exists ? ProductModel.fromDoc(doc) : null;
  }
}
