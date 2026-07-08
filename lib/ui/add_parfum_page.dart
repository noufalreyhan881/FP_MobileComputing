import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/parfum_bloc.dart';
import '../bloc/parfum_event.dart';
import '../models/parfum_model.dart';

class AddParfumPage extends StatefulWidget {
  const AddParfumPage({super.key});

  @override
  State<AddParfumPage> createState() => _AddParfumPageState();
}

class _AddParfumPageState extends State<AddParfumPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _brandController = TextEditingController();
  final _categoryController = TextEditingController();
  final _ratingController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    _brandController.dispose();
    _categoryController.dispose();
    _ratingController.dispose();
    super.dispose();
  }

  void _simpanParfum() {
    if (_formKey.currentState!.validate()) {
      final newParfum = ParfumModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        nama: _namaController.text,
        brand: _brandController.text,
        category: _categoryController.text,
        rating: double.parse(_ratingController.text),
      );

      context.read<ParfumBloc>().add(AddParfum(newParfum));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Parfum'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Parfum',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.water_drop),
                ),
                validator: (value) => value == null || value.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _brandController,
                decoration: const InputDecoration(
                  labelText: 'Brand / Merek',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.branding_watermark),
                ),
                validator: (value) => value == null || value.isEmpty ? 'Brand tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(
                  labelText: 'Kategori (contoh: Oriental, Floral)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                validator: (value) => value == null || value.isEmpty ? 'Kategori tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ratingController,
                decoration: const InputDecoration(
                  labelText: 'Rating (0.0 - 5.0)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.star),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Rating tidak boleh kosong';
                  final rating = double.tryParse(value);
                  if (rating == null || rating < 0 || rating > 5) {
                    return 'Rating harus berupa angka antara 0.0 - 5.0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: _simpanParfum,
                child: const Text('SIMPAN'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
