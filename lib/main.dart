import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/theme_controller.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/views/home_view.dart';
import 'package:southsea_cinema/views/settings_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadTheme();
  runApp(const SouthseaCinemaApp());
}

class SouthseaCinemaApp extends StatelessWidget {
  const SouthseaCinemaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeMode,
      builder: (BuildContext context, ThemeMode mode, Widget? child) {
        return MaterialApp(
          title: 'Southsea Cinema & Arts centre',
          debugShowCheckedModeBanner: false,
          themeMode: mode,
          theme: ThemeData.light().copyWith(
            colorScheme: ColorScheme.fromSeed(seedColor: cinemaBrand),
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.white,
              iconTheme: const IconThemeData(color: cinemaBrand),
              titleTextStyle: cinemaHeaderStyle.copyWith(color: Colors.black),
              elevation: 0,
            ),
          ),
          darkTheme: ThemeData.dark().copyWith(
            scaffoldBackgroundColor: cinemaBackground,
            colorScheme: ColorScheme.fromSeed(
              seedColor: cinemaBrand,
              brightness: Brightness.dark,
              primary: cinemaBrand,
              surface: cinemaSurface,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: cinemaSurface,
              iconTheme: IconThemeData(color: cinemaBrand),
              titleTextStyle: cinemaHeaderStyle,
              elevation: 0,
            ),
          ),
          initialRoute: '/',
          routes: {
            '/': (context) => const HomeView(),
            '/basket': (context) => const BasketView(),
            '/settings': (context) => const SettingsView(),
          },
        );
      },
    );
  }
}
