import 'package:equatable/equatable.dart';
import '../models/parfum_model.dart';

abstract class KatalogState extends Equatable {
  const KatalogState();
  
  @override
  List<Object> get props => [];
}

class KatalogInitial extends KatalogState {}

class KatalogLoading extends KatalogState {}

class KatalogLoaded extends KatalogState {
  final List<ParfumModel> parfums;

  const KatalogLoaded(this.parfums);

  @override
  List<Object> get props => [parfums];
}

class KatalogOffline extends KatalogState {}

class KatalogError extends KatalogState {
  final String message;

  const KatalogError(this.message);

  @override
  List<Object> get props => [message];
}