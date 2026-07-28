import 'package:cloud_firestore/cloud_firestore.dart';

enum ComplaintStatus { open, inProgress, resolved }

class ComplaintModel {
  final String id;
  final String raisedBy;
  final String raisedByName;
  final String subject;
  final String description;
  final String? orderId;
  final ComplaintStatus status;
  final DateTime createdAt;

  ComplaintModel({
    required this.id,
    required this.raisedBy,
    required this.raisedByName,
    required this.subject,
    required this.description,
    this.orderId,
    this.status = ComplaintStatus.open,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
        'raisedBy': raisedBy,
        'raisedByName': raisedByName,
        'subject': subject,
        'description': description,
        'orderId': orderId,
        'status': status.name,
        'createdAt': createdAt,
      };

  factory ComplaintModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};
    return ComplaintModel(
      id: doc.id,
      raisedBy: d['raisedBy'] ?? '',
      raisedByName: d['raisedByName'] ?? '',
      subject: d['subject'] ?? '',
      description: d['description'] ?? '',
      orderId: d['orderId'],
      status: ComplaintStatus.values.firstWhere((e) => e.name == d['status'], orElse: () => ComplaintStatus.open),
      createdAt: (d['createdAt'] is Timestamp) ? (d['createdAt'] as Timestamp).toDate() : DateTime.now(),
    );
  }
}
