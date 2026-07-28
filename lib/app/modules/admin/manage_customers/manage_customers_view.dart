import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/user_model.dart';
import '../../../../data/services/user_service.dart';

class ManageCustomersView extends StatelessWidget {
  const ManageCustomersView({super.key});

  @override
  Widget build(BuildContext context) {
    final userService = Get.find<UserService>();
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Customers')),
      body: StreamBuilder<List<UserModel>>(
        stream: userService.streamByRole(UserRole.customer),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final customers = snapshot.data!;
          if (customers.isEmpty) return const Center(child: Text('No customers yet.'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: customers.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final c = customers[i];
              return ListTile(
                leading: CircleAvatar(child: Text(c.name.isNotEmpty ? c.name[0].toUpperCase() : '?')),
                title: Text(c.name),
                subtitle: Text('${c.email}\n${c.phone}'),
                isThreeLine: true,
                trailing: Switch(
                  value: c.isActive,
                  onChanged: (val) => userService.setActive(c.uid, val),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
