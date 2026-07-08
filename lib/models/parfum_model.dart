import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'parfum_model.g.dart';

@HiveType(typeId: 0)
class ParfumModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String nama;

  @HiveField(2)
  final String brand;

  @HiveField(3)
  final String category;

  @HiveField(4)
  final double rating;

  @HiveField(5)
  final String? deskripsiWangi;

  @HiveField(6)
  final String? imageUrl;

  @HiveField(7)
  final bool isFavorite;

  const ParfumModel({
    required this.id,
    required this.nama,
    required this.brand,
    required this.category,
    required this.rating,
    this.deskripsiWangi,
    this.imageUrl,
    this.isFavorite = false,
  });

  ParfumModel copyWith({
    String? id,
    String? nama,
    String? brand,
    String? category,
    double? rating,
    String? deskripsiWangi,
    String? imageUrl,
    bool? isFavorite,
  }) {
    return ParfumModel(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      brand: brand ?? this.brand,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      deskripsiWangi: deskripsiWangi ?? this.deskripsiWangi,
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  factory ParfumModel.fromJson(Map<String, dynamic> json) {
    return ParfumModel(
      id: json['id'] as String,
      nama: json['nama'] as String,
      brand: json['brand'] as String,
      category: json['category'] as String,
      rating: (json['rating'] as num).toDouble(),
      deskripsiWangi: json['deskripsiWangi'] as String?,
      imageUrl: json['imageUrl'] as String?,
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'brand': brand,
      'category': category,
      'rating': rating,
      'deskripsiWangi': deskripsiWangi,
      'imageUrl': imageUrl,
      'isFavorite': isFavorite,
    };
  }

  @override
  List<Object?> get props => [
        id,
        nama,
        brand,
        category,
        rating,
        deskripsiWangi,
        imageUrl,
        isFavorite,
      ];
}