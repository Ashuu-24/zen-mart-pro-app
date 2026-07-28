import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/validators.dart';
import 'create_rider_controller.dart';

class CreateRiderView extends GetView<CreateRiderController> {
  const CreateRiderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Rider')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: controller.nameCtrl,
                decoration: const InputDecoration(labelText: 'Rider Name', border: OutlineInputBorder()),
                validator: (v) => Validators.required(v, field: 'Name'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller.emailCtrl,
                decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                validator: Validators.email,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller.phoneCtrl,
                decoration: const InputDecoration(labelText: 'Phone', border: OutlineInputBorder()),
                validator: Validators.phone,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller.vehicleCtrl,
                decoration: const InputDecoration(labelText: 'Vehicle Type', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller.passwordCtrl,
                decoration: const InputDecoration(
                    labelText: 'Temporary Password (share with rider)', border: OutlineInputBorder()),
                validator: Validators.password,
              ),
              const SizedBox(height: 20),
              Obx(() => ElevatedButton(
                    onPressed: controller.isLoading.value ? null : controller.submit,
                    style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                    child: controller.isLoading.value
                        ? const SizedBox(
                            height: 20, width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Text('Create Rider'),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
