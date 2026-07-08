import 'package:equatable/equatable.dart';
import '../models/parfum_model.dart';

abstract class ParfumEvent extends Equatable {
  const ParfumEvent();

  @override
  List<Object> get props => [];
}

class LoadParfum extends ParfumEvent {}

class SearchParfum extends ParfumEvent {
  final String query;
  const SearchParfum(this.query);
  @override
  List<Object> get props => [query];
}

class FilterParfum extends ParfumEvent {
  final String category; // 'Semua' untuk mereset filter
  const FilterParfum(this.category);
  @override
  List<Object> get props => [category];
}

class AddParfum extends ParfumEvent {
  final ParfumModel parfum;

  const AddParfum(this.parfum);

  @override
  List<Object> get props => [parfum];
}

class DeleteParfum extends ParfumEvent {
  final String id;

  const DeleteParfum(this.id);

  @override
  List<Object> get props => [id];
}