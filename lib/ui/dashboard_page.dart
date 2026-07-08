import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/parfum_bloc.dart';
import '../bloc/parfum_event.dart';
import '../bloc/parfum_state.dart';
import 'add_parfum_page.dart';
import 'detail_parfum_page.dart';
import 'katalog_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Filter Kategori'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Semua'),
                onTap: () {
                  context.read<ParfumBloc>().add(const FilterParfum('Semua'));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Oriental'),
                onTap: () {
                  context.read<ParfumBloc>().add(const FilterParfum('Oriental'));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Floral'),
                onTap: () {
                  context.read<ParfumBloc>().add(const FilterParfum('Floral'));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Fruity Floral'),
                onTap: () {
                  context.read<ParfumBloc>().add(const FilterParfum('Fruity Floral'));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Woody Spicy'),
                onTap: () {
                  context.read<ParfumBloc>().add(const FilterParfum('Woody Spicy'));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Woody'),
                onTap: () {
                  context.read<ParfumBloc>().add(const FilterParfum('Woody'));
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ParfumBloc, ParfumState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: _isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: 'Cari koleksiku...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.white54),
                    ),
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    onChanged: (query) {
                      context.read<ParfumBloc>().add(SearchParfum(query));
                    },
                  )
                : const Text('ScentLog'),
            actions: [
              if (state is ParfumLoaded)
                IconButton(
                  icon: Icon(_isSearching ? Icons.close : Icons.search),
                  onPressed: () {
                    setState(() {
                      if (_isSearching) {
                        _isSearching = false;
                        _searchController.clear();
                        context.read<ParfumBloc>().add(const SearchParfum(''));
                      } else {
                        _isSearching = true;
                      }
                    });
                  },
                ),
              if (state is ParfumLoaded)
                IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () => _showFilterDialog(context),
                ),
            ],
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(Icons.water_drop, size: 48, color: Colors.black87),
                      SizedBox(height: 12),
                      Text(
                        'ScentLog',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.library_books),
                  title: const Text('Koleksiku'),
                  selected: true,
                  selectedColor: Theme.of(context).primaryColor,
                  onTap: () {
                    Navigator.pop(context); // Tutup drawer
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.explore),
                  title: const Text('Katalog & Rekomendasi'),
                  onTap: () {
                    Navigator.pop(context); // Tutup drawer
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KatalogPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          body: _buildBodyContent(state),
          floatingActionButton: FloatingActionButton(
            backgroundColor: Theme.of(context).primaryColor,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddParfumPage(),
                ),
              );
            },
            child: const Icon(Icons.add, color: Colors.black),
          ),
        );
      },
    );
  }

  Widget _buildBodyContent(ParfumState state) {
    if (state is ParfumLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is ParfumError) {
      return Center(child: Text('Error: ${state.message}'));
    } else if (state is ParfumLoaded) {
      final parfums = state.filteredParfums;
      if (parfums.isEmpty) {
        return const Center(child: Text('Tidak ada parfum di koleksi Anda.'));
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).primaryColor.withValues(alpha: 0.2),
                  Theme.of(context).primaryColor.withValues(alpha: 0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
              ),
            ),
            child: const Text(
              'Koleksiku',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
          // === POIN 4: Penggunaan ListView.builder ===
          // Di sini kita menggunakan ListView.builder di halaman Dashboard.
          // ListView.builder ini sangat efisien untuk memori karena hanya 
          // me-render item yang sedang terlihat (tampil) di layar saja.
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: parfums.length,
              itemBuilder: (context, index) {
                final parfum = parfums[index];
                return Card(
            margin: const EdgeInsets.only(bottom: 16),
            color: Theme.of(context).colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: parfum.imageUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: parfum.imageUrl!.startsWith('http')
                          ? Image.network(
                              parfum.imageUrl!,
                              width: 50,
                              height: 50,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  _buildFallbackIcon(context),
                            )
                          : (parfum.imageUrl!.startsWith('assets/')
                              ? Image.asset(
                                  parfum.imageUrl!,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) =>
                                      _buildFallbackIcon(context),
                                )
                              : Image.file(
                                  File(parfum.imageUrl!),
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      _buildFallbackIcon(context),
                                )),
                    )
                  : _buildFallbackIcon(context),
              title: Text(
                parfum.nama,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(parfum.brand),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text('${parfum.rating}'),
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          parfum.category,
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (parfum.deskripsiWangi != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      parfum.deskripsiWangi!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ],
              ),
              // === POIN 5: Navigasi yang proper ===
              // Ketika item parfum di-tap, kita menggunakan Navigator.push()
              // untuk berpindah ke DetailParfumPage. Objek 'parfum' di-*pass* 
              // secara utuh agar halaman detail punya semua data yang dibutuhkan.
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailParfumPage(parfum: parfum),
                  ),
                );
              },
            ),
          );
        },
      ),
    ),
  ],
);
    }
    return const Center(child: Text('Memulai...'));
  }

  Widget _buildFallbackIcon(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Theme.of(context).primaryColor.withValues(alpha: 0.2),
      child: Icon(
        Icons.water_drop,
        color: Theme.of(context).primaryColor,
      ),
    );
  }
}
