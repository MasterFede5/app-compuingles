import 'package:flutter/material.dart';
import 'home_screen_shell.dart';

void main() {
  runApp(const CompuInglesApp());
}

class CompuInglesApp extends StatelessWidget {
  const CompuInglesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CompuInglés',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF040D25),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFFD700),
          surface: Color(0xFF07122D),
          background: Color(0xFF040D25),
        ),
        cardTheme: CardTheme(
          color: const Color(0xFF1A1A24),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: const HomeScreenShell(),
    );
  }
}
