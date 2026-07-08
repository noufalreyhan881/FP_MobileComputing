import 'package:flutter/material.dart';

// TODO: Implementasikan KatalogPage (StatelessWidget)
// Bikin GridView untuk semua parfum rekomendasi dari katalog
// Tambahin juga indikator kalo lagi offline.
class KatalogPage extends StatelessWidget {
  const KatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Katalog & Rekomendasi')),
      body: const Center(child: Text('TODO: Bikin Grid Katalog Parfum di sini')),
    );
  }
}
