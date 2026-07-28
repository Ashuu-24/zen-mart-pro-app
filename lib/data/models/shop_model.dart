import 'package:cloud_firestore/cloud_firestore.dart';

class ShopModel {
  final String id;
  final String name;
  final String? vendorId; // null until Super Admin assigns a vendor
  final String? bannerUrl;
  final String address;
  final String categoryId; // e.g. "Food", "Grocery", "Electronics"
  final bool isActive;
  final double rating;
  final DateTime createdAt;

  ShopModel({
    required this.id,
    required this.name,
    this.vendorId,
    this.bannerUrl,
    required this.address,
    required this.categoryId,
    this.isActive = true,
    this.rating = 0.0,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
        'name': name,
        'vendorId': vendorId,
        'bannerUrl': bannerUrl,
        'address': address,
        'categoryId': categoryId,
        'isActive': isActive,
        'rating': rating,
        'createdAt': createdAt,
      };

  factory ShopModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};
    return ShopModel(
      id: doc.id,
      name: d['name'] ?? '',
      vendorId: d['vendorId'],
      bannerUrl: d['bannerUrl'],
      address: d['address'] ?? '',
      categoryId: d['categoryId'] ?? '',
      isActive: d['isActive'] ?? true,
      rating: (d['rating'] as num?)?.toDouble() ?? 0.0,
      createdAt: (d['createdAt'] is Timestamp) ? (d['createdAt'] as Timestamp).toDate() : DateTime.now(),
    );
  }
}
