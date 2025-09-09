import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:my_app/core/configs/theme/app_theme.dart';
import 'package:my_app/firebase_options.dart';
import 'package:my_app/presentation/mode/bloc/theme_cubit.dart';
import 'package:my_app/presentation/splash/pages/splash.dart';
import 'package:my_app/service_locator.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
   await Supabase.initialize(
    url: 'https://arurjoffsopmhufqmdhg.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFydXJqb2Zmc29wbWh1ZnFtZGhnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDk4ODE0NTgsImV4cCI6MjA2NTQ1NzQ1OH0.MPOdDWQf669XEvOe9JFQd8LFhXwcJHwdaDx8rAwzaHs',
  );
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await initializeDependencies(); 

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => ThemeCubit())],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, state) {
          return MaterialApp(
            themeMode: state,
            darkTheme: AppTheme.darkTheme,
            debugShowCheckedModeBanner: false,
            title: 'Spotify App',
            theme: AppTheme.lightTheme,
            home: const SplashPage(),
          ); 
        },
      ),
    );
  }
}
