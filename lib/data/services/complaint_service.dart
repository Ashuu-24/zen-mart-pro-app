import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/complaint_model.dart';

class ComplaintService {
  final _db = FirebaseFirestore.instance;
  CollectionReference<Map<String, dynamic>> get _complaints => _db.collection('complaints');

  Future<void> fileComplaint(ComplaintModel complaint) async {
    await _complaints.add(complaint.toMap());
  }

  Future<void> updateStatus(String id, ComplaintStatus status) {
    return _complaints.doc(id).update({'status': status.name});
  }

  /// Super Admin: every complaint, real-time.
  Stream<List<ComplaintModel>> streamAllComplaints() {
    return _complaints.orderBy('createdAt', descending: true).snapshots().map(
        (s) => s.docs.map((d) => ComplaintModel.fromDoc(d)).toList());
  }
}
