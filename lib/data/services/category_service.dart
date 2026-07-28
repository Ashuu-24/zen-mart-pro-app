import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category_model.dart';

class CategoryService {
  final _db = FirebaseFirestore.instance;
  CollectionReference<Map<String, dynamic>> get _categories => _db.collection('categories');

  Future<String> addCategory(String name, {String? iconUrl}) async {
    final ref = await _categories.add({'name': name, 'iconUrl': iconUrl});
    return ref.id;
  }

  Future<void> updateCategory(String id, Map<String, dynamic> data) => _categories.doc(id).update(data);

  Future<void> deleteCategory(String id) => _categories.doc(id).delete();

  Stream<List<CategoryModel>> streamCategories() {
    return _categories.snapshots().map((s) => s.docs.map((d) => CategoryModel.fromDoc(d)).toList());
  }
}
