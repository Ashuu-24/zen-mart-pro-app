import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/complaint_model.dart';
import '../../../../data/services/auth_service.dart';
import '../../../../data/services/complaint_service.dart';

class HelpSupportView extends StatefulWidget {
  const HelpSupportView({super.key});

  @override
  State<HelpSupportView> createState() => _HelpSupportViewState();
}

class _HelpSupportViewState extends State<HelpSupportView> {
  final _subjectCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  bool _submitting = false;

  Future<void> _submit() async {
    if (_subjectCtrl.text.trim().isEmpty || _descCtrl.text.trim().isEmpty) {
      Get.snackbar('Missing Info', 'Please fill in both subject and description.');
      return;
    }
    setState(() => _submitting = true);
    try {
      final authService = Get.find<AuthService>();
      final profile = await authService.fetchCurrentUserProfile();
      await Get.find<ComplaintService>().fileComplaint(ComplaintModel(
        id: '',
        raisedBy: authService.currentFirebaseUser!.uid,
        raisedByName: profile?.name ?? 'Customer',
        subject: _subjectCtrl.text.trim(),
        description: _descCtrl.text.trim(),
      ));
      _subjectCtrl.clear();
      _descCtrl.clear();
      Get.snackbar('Submitted', 'Your complaint has been sent to the Super Admin.');
    } finally {
      setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Have an issue with an order, a shop, or the app? Let us know.'),
            const SizedBox(height: 16),
            TextField(
              controller: _subjectCtrl,
              decoration: const InputDecoration(labelText: 'Subject', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descCtrl,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Describe the issue', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitting ? null : _submit,
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              child: _submitting
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Text('Submit Complaint'),
            ),
          ],
        ),
      ),
    );
  }
}
