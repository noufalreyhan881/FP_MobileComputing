import 'package:equatable/equatable.dart';

// TODO: Implementasikan ParfumState
// State-state untuk parfum: ParfumInitial, ParfumLoading, ParfumLoaded, ParfumError
abstract class ParfumState extends Equatable {
  const ParfumState();
  
  @override
  List<Object> get props => [];
}

// TODO: Bikin class turunannya di bawah sini
class ParfumInitial extends ParfumState {}
