import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/complaint_model.dart';
import '../../../../data/services/complaint_service.dart';

class ComplaintsView extends StatelessWidget {
  const ComplaintsView({super.key});

  @override
  Widget build(BuildContext context) {
    final complaintService = Get.find<ComplaintService>();
    return Scaffold(
      appBar: AppBar(title: const Text('Complaints')),
      body: StreamBuilder<List<ComplaintModel>>(
        stream: complaintService.streamAllComplaints(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final complaints = snapshot.data!;
          if (complaints.isEmpty) return const Center(child: Text('No complaints filed.'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: complaints.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final c = complaints[i];
              return ListTile(
                title: Text(c.subject),
                subtitle: Text('${c.raisedByName}: ${c.description}'),
                isThreeLine: true,
                trailing: DropdownButton<ComplaintStatus>(
                  value: c.status,
                  items: ComplaintStatus.values
                      .map((s) => DropdownMenuItem(value: s, child: Text(s.name)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) complaintService.updateStatus(c.id, val);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
