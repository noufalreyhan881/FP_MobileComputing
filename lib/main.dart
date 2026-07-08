import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/parfum_model.dart';
import 'repository/parfum_repository.dart';
import 'bloc/parfum_bloc.dart';
import 'bloc/parfum_event.dart';
import 'bloc/katalog_bloc.dart';
import 'ui/dashboard_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ParfumModelAdapter());

  final repository = ParfumRepository();
  await repository.initLocalData();

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final ParfumRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ParfumBloc>(
          create: (context) => ParfumBloc(repository: repository)..add(LoadParfum()),
        ),
        BlocProvider<KatalogBloc>(
          create: (context) => KatalogBloc(repository: repository),
        ),
      ],
      child: MaterialApp(
        title: 'ScentLog',
        theme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: const Color(0xFFE8D3A2), // Elegant gold/beige
          scaffoldBackgroundColor: const Color(0xFF121212),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFFE8D3A2),
            secondary: Color(0xFFD4AF37),
            surface: Color(0xFF1E1E1E),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF1E1E1E),
            elevation: 0,
            centerTitle: true,
          ),
          useMaterial3: true,
        ),
        home: const DashboardPage(),
      ),
    );
  }
}
