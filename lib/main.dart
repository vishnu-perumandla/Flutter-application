import 'package:flutter/material.dart';
import 'core/theme_provider.dart';
import 'pages/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ThemeProvider themeProvider = ThemeProvider();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeProvider,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: themeProvider.currentTheme,

          theme: ThemeData(
            primarySwatch: Colors.indigo,
            scaffoldBackgroundColor: const Color(0xFFF5F7FA),
          ),

          darkTheme: ThemeData.dark(),

          home: HomeScreen(themeProvider: themeProvider), // ✅ IMPORTANT
        );
      },
    );
  }
}