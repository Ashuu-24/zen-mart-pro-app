import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String shopId;
  final String name;
  final String description;
  final double price;
  final int stock;
  final String categoryId;
  final String? imageUrl;
  final bool isAvailable;
  final DateTime createdAt;

  ProductModel({
    required this.id,
    required this.shopId,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.categoryId,
    this.imageUrl,
    this.isAvailable = true,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
        'shopId': shopId,
        'name': name,
        'description': description,
        'price': price,
        'stock': stock,
        'categoryId': categoryId,
        'imageUrl': imageUrl,
        'isAvailable': isAvailable,
        'createdAt': createdAt,
      };

  factory ProductModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};
    return ProductModel(
      id: doc.id,
      shopId: d['shopId'] ?? '',
      name: d['name'] ?? '',
      description: d['description'] ?? '',
      price: (d['price'] as num?)?.toDouble() ?? 0.0,
      stock: (d['stock'] as num?)?.toInt() ?? 0,
      categoryId: d['categoryId'] ?? '',
      imageUrl: d['imageUrl'],
      isAvailable: d['isAvailable'] ?? true,
      createdAt: (d['createdAt'] is Timestamp) ? (d['createdAt'] as Timestamp).toDate() : DateTime.now(),
    );
  }

  ProductModel copyWith({String? name, String? description, double? price, int? stock, bool? isAvailable}) {
    return ProductModel(
      id: id,
      shopId: shopId,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      categoryId: categoryId,
      imageUrl: imageUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt,
    );
  }
}
