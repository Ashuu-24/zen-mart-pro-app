import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryModel {
  final String id;
  final String name;
  final String? iconUrl;

  CategoryModel({required this.id, required this.name, this.iconUrl});

  Map<String, dynamic> toMap() => {'name': name, 'iconUrl': iconUrl};

  factory CategoryModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};
    return CategoryModel(id: doc.id, name: d['name'] ?? '', iconUrl: d['iconUrl']);
  }
}
