import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../repository/parfum_repository.dart';
import 'katalog_event.dart';
import 'katalog_state.dart';

class KatalogBloc extends Bloc<KatalogEvent, KatalogState> {
  final ParfumRepository repository;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  bool _isOnline = false;

  KatalogBloc({required this.repository}) : super(KatalogInitial()) {
    on<LoadKatalog>(_onLoadKatalog);
    on<UpdateKatalogConnection>(_onUpdateConnection);
    on<ToggleKatalogFavorite>(_onToggleKatalogFavorite);

    _checkInitialConnection();

    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) {
      final hasInternet = !results.contains(ConnectivityResult.none);
      add(UpdateKatalogConnection(hasInternet));
    });
  }

  Future<void> _checkInitialConnection() async {
    final results = await Connectivity().checkConnectivity();
    final hasInternet = !results.contains(ConnectivityResult.none);
    add(UpdateKatalogConnection(hasInternet));
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    return super.close();
  }

  void _onUpdateConnection(UpdateKatalogConnection event, Emitter<KatalogState> emit) {
    if (_isOnline == event.isOnline && state is! KatalogInitial) return;
    _isOnline = event.isOnline;
    
    if (state is KatalogInitial) {
      add(LoadKatalog());
    }
  }

  // === POIN 1 & 3: BLoC State Management & Offline Fallback Logic ===
  // Di sini letak logika utama pengaturan State dan Fallback.
  // 1. Ubah UI ke status Loading.
  // 2. Cek apakah Online:
  //    - YA: Ambil data dari API (_isOnline = true)
  //    - TIDAK: Ambil data dari cache Hive offline. 
  // 3. Emit state loaded/offline/error ke UI.
  Future<void> _onLoadKatalog(LoadKatalog event, Emitter<KatalogState> emit) async {
    emit(KatalogLoading());
    try {
      if (_isOnline) {
        final parfums = await repository.getKatalogOnline();
        emit(KatalogLoaded(parfums));
      } else {
        final offlineParfums = await repository.getKatalogOffline();
        if (offlineParfums.isNotEmpty) {
          emit(KatalogLoaded(offlineParfums));
        } else {
          emit(KatalogOffline());
        }
      }
    } catch (e) {
      emit(KatalogError(e.toString()));
    }
  }

  Future<void> _onToggleKatalogFavorite(ToggleKatalogFavorite event, Emitter<KatalogState> emit) async {
    if (state is KatalogLoaded) {
      final currentState = state as KatalogLoaded;
      
      try {
        await repository.toggleKatalogFavorite(event.id);
        
        // Optimistic UI update
        final updatedParfums = currentState.parfums.map((p) {
          if (p.id == event.id) {
            return p.copyWith(isFavorite: !p.isFavorite);
          }
          return p;
        }).toList();
        
        emit(KatalogLoaded(updatedParfums));
      } catch (e) {
        emit(KatalogError(e.toString()));
      }
    }
  }
}