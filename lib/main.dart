import 'package:flutter/material.dart';
import 'profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cyberpunk Profile',
      debugShowCheckedModeBanner: false,

      // ===============================
      // Cyberpunk Theme
      // ===============================
      theme: ThemeData(
        brightness: Brightness.dark,

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFE600), // Neon Yellow
          brightness: Brightness.dark,
                  primary: const Color(0xFFFFE600), // เหลือง
          secondary: const Color(0xFF00FF9C), // เขียว
          surface: Colors.black,
        ),

        scaffoldBackgroundColor: Colors.black,

        // Text Theme (Glow Style)
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: Color(0xFFFFE600),
            fontWeight: FontWeight.bold,
          ),
          bodyMedium: TextStyle(color: Color(0xFF00FF9C)),
        ),

        // AppBar Theme (เผื่อใช้หน้าอื่น)
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Color(0xFFFFE600),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Color(0xFF00FF9C)),
        ),
      ),

      home: const ProfilePage(),
    );
  }
}
