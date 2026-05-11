import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Vault',
      debugShowCheckedModeBanner: false,

      // --- App-wide theme ---
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2D6A4F), // deep green accent
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),

      home: const LoginPage(),
    );
  }
}
