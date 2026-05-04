import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_concept/provider/auth_provider.dart';
import 'package:provider_concept/provider/count_provider.dart';
import 'package:provider_concept/provider/example_one_provider.dart';
import 'package:provider_concept/provider/favorite_provider.dart';
import 'package:provider_concept/provider/light_provider.dart';
import 'package:provider_concept/provider/theme_changer_provider.dart';
import 'package:provider_concept/screen/dark_theme.dart';
import 'package:provider_concept/screen/example_one_screen.dart';
import 'package:provider_concept/screen/favorite/favorite_screen.dart';
import 'package:provider_concept/screen/light_switch.dart';
import 'package:provider_concept/screen/login.dart';
import 'package:provider_concept/screen/value_notify_listner.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LightProvider()),
        ChangeNotifierProvider(create: (_) => ExampleOneProvider()),
        ChangeNotifierProvider(create: (_) => CountProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => ThemeChangerProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: Builder(
        builder: (BuildContext context) {
          final themeChangerProvider = Provider.of<ThemeChangerProvider>(
            context,
          );
          return MaterialApp(
            title: 'Flutter Demo',
            debugShowCheckedModeBanner: false,
            themeMode: themeChangerProvider.themeMode,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.deepPurple,
              ),
            ),
            darkTheme:ThemeData(
              brightness: Brightness.dark,

            ) ,
            home:  LoginScreen(),
          );
        },
      ),
    );
  }
}
