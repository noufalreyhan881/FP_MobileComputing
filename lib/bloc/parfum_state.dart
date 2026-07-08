import 'package:equatable/equatable.dart';
import '../models/parfum_model.dart';

abstract class ParfumState extends Equatable {
  const ParfumState();
  
  @override
  List<Object> get props => [];
}

class ParfumInitial extends ParfumState {}

class ParfumLoading extends ParfumState {}

class ParfumLoaded extends ParfumState {
  final List<ParfumModel> parfums;
  final List<ParfumModel> filteredParfums;

  const ParfumLoaded({
    required this.parfums,
    required this.filteredParfums,
  });

  ParfumLoaded copyWith({
    List<ParfumModel>? parfums,
    List<ParfumModel>? filteredParfums,
  }) {
    return ParfumLoaded(
      parfums: parfums ?? this.parfums,
      filteredParfums: filteredParfums ?? this.filteredParfums,
    );
  }

  @override
  List<Object> get props => [parfums, filteredParfums];
}

class ParfumError extends ParfumState {
  final String message;

  const ParfumError(this.message);

  @override
  List<Object> get props => [message];
}