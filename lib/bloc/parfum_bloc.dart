import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/parfum_repository.dart';
import 'parfum_event.dart';
import 'parfum_state.dart';

class ParfumBloc extends Bloc<ParfumEvent, ParfumState> {
  final ParfumRepository repository;

  ParfumBloc({required this.repository}) : super(ParfumInitial()) {
    on<LoadParfum>(_onLoadParfum);
    on<SearchParfum>(_onSearchParfum);
    on<FilterParfum>(_onFilterParfum);
    on<AddParfum>(_onAddParfum);
    on<DeleteParfum>(_onDeleteParfum);
  }

  Future<void> _onLoadParfum(LoadParfum event, Emitter<ParfumState> emit) async {
    emit(ParfumLoading());
    try {
      final parfums = await repository.getLokalKoleksi();
      emit(ParfumLoaded(
        parfums: parfums,
        filteredParfums: parfums,
      ));
    } catch (e) {
      emit(ParfumError(e.toString()));
    }
  }

  void _onSearchParfum(SearchParfum event, Emitter<ParfumState> emit) {
    if (state is ParfumLoaded) {
      final currentState = state as ParfumLoaded;
      final query = event.query.toLowerCase();
      
      if (query.isEmpty) {
        emit(currentState.copyWith(filteredParfums: currentState.parfums));
        return;
      }

      final filtered = currentState.parfums.where((p) {
        return p.nama.toLowerCase().contains(query) || 
               p.brand.toLowerCase().contains(query);
      }).toList();

      emit(currentState.copyWith(filteredParfums: filtered));
    }
  }

  void _onFilterParfum(FilterParfum event, Emitter<ParfumState> emit) {
    if (state is ParfumLoaded) {
      final currentState = state as ParfumLoaded;
      
      if (event.category == 'Semua') {
        emit(currentState.copyWith(filteredParfums: currentState.parfums));
        return;
      }

      final filtered = currentState.parfums.where((p) {
        return p.category.toLowerCase() == event.category.toLowerCase();
      }).toList();

      emit(currentState.copyWith(filteredParfums: filtered));
    }
  }

  Future<void> _onAddParfum(AddParfum event, Emitter<ParfumState> emit) async {
    try {
      await repository.addParfum(event.parfum);
      add(LoadParfum());
    } catch (e) {
      emit(ParfumError(e.toString()));
    }
  }

  Future<void> _onDeleteParfum(DeleteParfum event, Emitter<ParfumState> emit) async {
    try {
      await repository.deleteParfum(event.id);
      add(LoadParfum());
    } catch (e) {
      emit(ParfumError(e.toString()));
    }
  }
}