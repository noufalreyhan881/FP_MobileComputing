import 'package:flutter/material.dart';

// TODO: Implementasikan DashboardPage (StatefulWidget)
// Bikin tampilan list koleksi parfum, fitur search, filter, dan drawer menu
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ScentLog Dashboard')),
      body: const Center(child: Text('TODO: Bikin List Koleksi Parfum di sini')),
    );
  }
}
