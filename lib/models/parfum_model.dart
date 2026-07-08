import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

// part 'parfum_model.g.dart'; // TODO: Uncomment ini kalau mau generate adapter Hive

// TODO: Implementasikan ParfumModel
// Tambahin property: id, nama, brand, category, rating, deskripsiWangi, imageUrl, isFavorite
// Kasih anotasi @HiveType dan @HiveField buat nyimpen ke local storage.
// Lengkapi dengan method copyWith, fromJson, dan toJson.
class ParfumModel extends Equatable {
  const ParfumModel();

  @override
  List<Object?> get props => [];
}
