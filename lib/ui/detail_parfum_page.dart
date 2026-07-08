import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/parfum_bloc.dart';
import '../bloc/parfum_event.dart';
import '../models/parfum_model.dart';

class DetailParfumPage extends StatelessWidget {
  final ParfumModel parfum;

  const DetailParfumPage({super.key, required this.parfum});

  void _hapusParfum(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Parfum'),
        content: Text('Apakah Anda yakin ingin menghapus ${parfum.nama}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              context.read<ParfumBloc>().add(DeleteParfum(parfum.id));
              Navigator.pop(context); // Tutup dialog
              Navigator.pop(context); // Kembali ke dashboard
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Parfum'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (parfum.imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: parfum.imageUrl!.startsWith('http')
                    ? Image.network(
                        parfum.imageUrl!,
                        height: 250,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(context),
                      )
                    : (parfum.imageUrl!.startsWith('assets/')
                        ? Image.asset(
                            parfum.imageUrl!,
                            height: 250,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(context),
                          )
                        : Image.file(
                            File(parfum.imageUrl!),
                            height: 250,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(context),
                          )),
              )
            else
              _buildFallbackIcon(context),
            const SizedBox(height: 24),
            Text(
              parfum.nama,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              parfum.brand,
              style: TextStyle(
                fontSize: 18,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 24),
            if (parfum.deskripsiWangi != null) ...[
              Text(
                parfum.deskripsiWangi!,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
            ],
            Card(
              color: Theme.of(context).colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildInfoRow(context, Icons.category, 'Kategori', parfum.category),
                    const Divider(height: 24),
                    _buildInfoRow(context, Icons.star, 'Rating', parfum.rating.toString()),
                    const Divider(height: 24),
                    _buildInfoRow(context, Icons.fingerprint, 'ID Sistem', parfum.id),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(color: Colors.redAccent),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                icon: const Icon(Icons.delete),
                label: const Text('HAPUS PARFUM'),
                onPressed: () => _hapusParfum(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFallbackIcon(BuildContext context) {
    return CircleAvatar(
      radius: 60,
      backgroundColor: Theme.of(context).primaryColor.withValues(alpha: 0.2),
      child: Icon(
        Icons.water_drop,
        size: 60,
        color: Theme.of(context).primaryColor,
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Theme.of(context).primaryColor),
        const SizedBox(width: 16),
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
