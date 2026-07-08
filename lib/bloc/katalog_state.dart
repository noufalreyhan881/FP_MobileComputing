import 'package:equatable/equatable.dart';

// TODO: Implementasikan KatalogState
// Bikin abstract class KatalogState dan class-class state turunannya
// contoh: KatalogInitial, KatalogLoading, KatalogLoaded, KatalogOffline, KatalogError
abstract class KatalogState extends Equatable {
  const KatalogState();
  
  @override
  List<Object> get props => [];
}

// TODO: Bikin class turunannya di bawah sini
class KatalogInitial extends KatalogState {}
