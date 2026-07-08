import 'package:equatable/equatable.dart';

// TODO: Implementasikan KatalogEvent
// Bikin abstract class KatalogEvent dan class-class event turunannya
// contoh: LoadKatalog, UpdateKatalogConnection, ToggleKatalogFavorite
abstract class KatalogEvent extends Equatable {
  const KatalogEvent();

  @override
  List<Object> get props => [];
}
