import 'package:equatable/equatable.dart';

abstract class KatalogEvent extends Equatable {
  const KatalogEvent();

  @override
  List<Object> get props => [];
}

class LoadKatalog extends KatalogEvent {}

class UpdateKatalogConnection extends KatalogEvent {
  final bool isOnline;
  const UpdateKatalogConnection(this.isOnline);
  
  @override
  List<Object> get props => [isOnline];
}

class ToggleKatalogFavorite extends KatalogEvent {
  final String id;
  const ToggleKatalogFavorite(this.id);

  @override
  List<Object> get props => [id];
}