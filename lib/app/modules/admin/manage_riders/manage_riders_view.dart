import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/user_model.dart';
import '../../../../data/services/user_service.dart';
import 'create_rider_controller.dart';
import 'create_rider_view.dart';

class ManageRidersView extends StatelessWidget {
  const ManageRidersView({super.key});

  @override
  Widget build(BuildContext context) {
    final userService = Get.find<UserService>();
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Riders')),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('New Rider'),
        onPressed: () {
          Get.put(CreateRiderController());
          Get.to(() => const CreateRiderView());
        },
      ),
      body: StreamBuilder<List<UserModel>>(
        stream: userService.streamByRole(UserRole.rider),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final riders = snapshot.data!;
          if (riders.isEmpty) return const Center(child: Text('No riders yet. Tap "New Rider" to add one.'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: riders.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final r = riders[i];
              return ListTile(
                leading: CircleAvatar(child: Text(r.name.isNotEmpty ? r.name[0].toUpperCase() : '?')),
                title: Text(r.name),
                subtitle: Text('${r.phone} · ${r.vehicleType ?? "Vehicle N/A"}'),
                trailing: Switch(
                  value: r.isActive,
                  onChanged: (val) => userService.setActive(r.uid, val),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
