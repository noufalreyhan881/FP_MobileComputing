import 'package:flutter/material.dart';

// TODO: Implementasikan AddParfumPage (StatefulWidget)
// Bikin form input untuk nambahin parfum baru (nama, brand, dll)
class AddParfumPage extends StatefulWidget {
  const AddParfumPage({super.key});

  @override
  State<AddParfumPage> createState() => _AddParfumPageState();
}

class _AddParfumPageState extends State<AddParfumPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Parfum')),
      body: const Center(child: Text('TODO: Bikin Form Add Parfum di sini')),
    );
  }
}
