import 'package:flutter/material.dart';
import '../models/parfum_model.dart';

// TODO: Implementasikan DetailParfumPage (StatelessWidget)
// Bikin tampilan detail informasi parfum dan tombol hapus parfum
class DetailParfumPage extends StatelessWidget {
  final ParfumModel parfum;

  const DetailParfumPage({super.key, required this.parfum});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Parfum')),
      body: const Center(child: Text('TODO: Bikin Halaman Detail di sini')),
    );
  }
}
