import 'package:flutter/material.dart';
import 'package:kopiku/models/menu_model.dart';
import 'package:kopiku/services/firestore_service.dart';
import 'package:kopiku/shared/theme.dart';
import 'package:kopiku/widgets/custom_button.dart';

class EditMenuScreen extends StatefulWidget {
  final MenuModel? menu;
  const EditMenuScreen({super.key, this.menu});

  @override
  State<EditMenuScreen> createState() => _EditMenuScreenState();
}

class _EditMenuScreenState extends State<EditMenuScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _categoryController;
  late TextEditingController _descController;
  late TextEditingController _imageController;
  bool _isLoading = false;

  bool _isAvailable = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.menu?.name ?? '');
    _priceController = TextEditingController(text: widget.menu?.price.toInt().toString() ?? '');
    _categoryController = TextEditingController(text: widget.menu?.category ?? '');
    _descController = TextEditingController(text: widget.menu?.description ?? '');
    _imageController = TextEditingController(text: widget.menu?.imageUrl ?? '');
    _isAvailable = widget.menu?.isAvailable ?? true;
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      final fs = FirestoreService();
      final menuData = MenuModel(
        id: widget.menu?.id ?? '',
        name: _nameController.text,
        price: double.parse(_priceController.text),
        category: _categoryController.text,
        description: _descController.text,
        imageUrl: _imageController.text,
        rating: widget.menu?.rating ?? 4.5,
        isAvailable: _isAvailable,
      );

      try {
        if (widget.menu == null) {
          await fs.addMenu(menuData);
        } else {
          await fs.updateMenu(menuData);
        }
        if (mounted) Navigator.pop(context);
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.menu == null ? 'Tambah Menu' : 'Edit Menu')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Nama Menu'),
                validator: (v) => v!.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: 'Harga (Angka)'),
                keyboardType: TextInputType.number,
                validator: (v) => double.tryParse(v!) == null ? 'Masukkan angka valid' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(labelText: 'Kategori'),
                validator: (v) => v!.isEmpty ? 'Kategori tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imageController,
                decoration: const InputDecoration(labelText: 'URL Gambar'),
                validator: (v) => !v!.startsWith('http') ? 'Masukkan URL yang valid' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(labelText: 'Deskripsi'),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Status Tersedia'),
                value: _isAvailable,
                activeColor: AppColors.primary,
                onChanged: (val) => setState(() => _isAvailable = val),
              ),
              const SizedBox(height: 32),
              CustomButton(text: 'SIMPAN PERUBAHAN', isLoading: _isLoading, onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}
