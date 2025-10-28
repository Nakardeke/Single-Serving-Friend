import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:single_serving_friend/splash_screen.dart';
import 'package:single_serving_friend/theme_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Single Serving Friend',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(primaryColor: themeProvider.primaryColor),
      darkTheme: ThemeData.dark().copyWith(primaryColor: themeProvider.primaryColor),
      themeMode: themeProvider.themeMode,
      home: const SplashScreen(),
    );
  }
}