import 'package:flutter/material.dart';

// TODO: Implementasikan KatalogFavoritePage (StatelessWidget)
// Bikin GridView untuk nampilin parfum favorit yang udah ditandain dari katalog
class KatalogFavoritePage extends StatelessWidget {
  const KatalogFavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist Katalog')),
      body: const Center(child: Text('TODO: Bikin Grid Favorite Parfum di sini')),
    );
  }
}
