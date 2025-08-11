import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:notesproject/cubits/drawer_cubit.dart';
import 'package:notesproject/cubits/theme_cubit.dart';
import 'package:notesproject/screens/home_screen.dart';
import 'package:notesproject/screens/splash_screen.dart';
import 'package:notesproject/utilities/app_routes.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesproject/theme/app_theme.dart';
import 'models/add_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var directory = await getApplicationDocumentsDirectory();
  Hive.init(directory.path);
  Hive.registerAdapter(AddModelAdapter());
  await Hive.openBox<AddModel>('notes');

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DrawerCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          themeMode: themeMode,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,

          initialRoute: splashScreenRoute,
          routes: {
            splashScreenRoute: (context) => const SplashScreen(),
            homeScreenRoute: (context) => HomeScreen(),
          },
        );
      },
    );
  }
}
