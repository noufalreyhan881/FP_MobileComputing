import 'package:equatable/equatable.dart';

// TODO: Implementasikan ParfumEvent
// Event-event untuk parfum: LoadParfum, SearchParfum, FilterParfum, AddParfum, DeleteParfum
abstract class ParfumEvent extends Equatable {
  const ParfumEvent();

  @override
  List<Object> get props => [];
}
