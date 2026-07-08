import 'package:flutter_bloc/flutter_bloc.dart';
import 'katalog_event.dart';
import 'katalog_state.dart';

// TODO: Implementasikan KatalogBloc di sini
// Jangan lupa tambahin logic untuk check koneksi (online/offline)
// dan fallback ke cache Hive kalau offline.
class KatalogBloc extends Bloc<KatalogEvent, KatalogState> {
  KatalogBloc() : super(KatalogInitial()) {
    // TODO: Register event handler (contoh: on<LoadKatalog>(_onLoadKatalog))
  }
}
