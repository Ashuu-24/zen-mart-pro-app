import 'package:cloud_firestore/cloud_firestore.dart';

/// All roles supported by the Zen Mart Pro ecosystem.
/// Stored as a plain string in Firestore ('role' field) so it survives
/// enum renames; the enum is only used inside the app.
enum UserRole { superAdmin, vendor, customer, rider }

UserRole roleFromString(String value) {
  switch (value) {
    case 'superAdmin':
      return UserRole.superAdmin;
    case 'vendor':
      return UserRole.vendor;
    case 'rider':
      return UserRole.rider;
    case 'customer':
    default:
      return UserRole.customer;
  }
}

String roleToString(UserRole role) => role.name;

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final UserRole role;
  final bool isActive;
  final DateTime createdAt;

  // Role-specific optional fields
  final String? shopId; // vendor only
  final String? vehicleType; // rider only
  final double? riderRating; // rider only
  final double? walletBalance; // rider / vendor earnings

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.isActive = true,
    DateTime? createdAt,
    this.shopId,
    this.vehicleType,
    this.riderRating,
    this.walletBalance,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phone': phone,
      'role': roleToString(role),
      'isActive': isActive,
      'createdAt': createdAt,
      if (shopId != null) 'shopId': shopId,
      if (vehicleType != null) 'vehicleType': vehicleType,
      if (riderRating != null) 'riderRating': riderRating,
      if (walletBalance != null) 'walletBalance': walletBalance,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      role: roleFromString(map['role'] ?? 'customer'),
      isActive: map['isActive'] ?? true,
      createdAt: (map['createdAt'] is Timestamp)
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
      shopId: map['shopId'],
      vehicleType: map['vehicleType'],
      riderRating: (map['riderRating'] as num?)?.toDouble(),
      walletBalance: (map['walletBalance'] as num?)?.toDouble(),
    );
  }

  factory UserModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    data['uid'] = doc.id;
    return UserModel.fromMap(data);
  }
}
