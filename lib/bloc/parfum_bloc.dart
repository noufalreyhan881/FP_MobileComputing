import 'package:flutter_bloc/flutter_bloc.dart';
import 'parfum_event.dart';
import 'parfum_state.dart';

// TODO: Implementasikan ParfumBloc
// Tambahin logic untuk LoadParfum lokal, Search, Filter, Add, dan Delete parfum.
class ParfumBloc extends Bloc<ParfumEvent, ParfumState> {
  ParfumBloc() : super(ParfumInitial()) {
    // TODO: Register event handler
  }
}
