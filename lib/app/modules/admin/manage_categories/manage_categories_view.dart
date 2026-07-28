import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/models/category_model.dart';
import '../../../../data/services/category_service.dart';

class ManageCategoriesView extends StatefulWidget {
  const ManageCategoriesView({super.key});

  @override
  State<ManageCategoriesView> createState() => _ManageCategoriesViewState();
}

class _ManageCategoriesViewState extends State<ManageCategoriesView> {
  final _categoryService = Get.find<CategoryService>();
  final _nameCtrl = TextEditingController();

  void _addCategory() async {
    if (_nameCtrl.text.trim().isEmpty) return;
    await _categoryService.addCategory(_nameCtrl.text.trim());
    _nameCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Categories')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(labelText: 'New category name', border: OutlineInputBorder()),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _addCategory, child: const Text('Add')),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<List<CategoryModel>>(
              stream: _categoryService.streamCategories(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                final cats = snapshot.data!;
                if (cats.isEmpty) return const Center(child: Text('No categories yet.'));
                return ListView.builder(
                  itemCount: cats.length,
                  itemBuilder: (context, i) => ListTile(
                    title: Text(cats[i].name),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => _categoryService.deleteCategory(cats[i].id),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
