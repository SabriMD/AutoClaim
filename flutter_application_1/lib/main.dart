import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color bleuPrincipal = Color(0xFF004AAD);
  static const Color bleuLuminuex = Color(0xFF38B6FF);
  static const Color bleuOmbre = Color(0xFF002D62);
  static const Color vertEmeraude = Color(0xFF008F39);
  static const Color vertBrillant = Color(0xFF4ADE80);
  static const Color vertSombre = Color(0xFF065F46);
  static const Color fondLuminuex = Color(0xFFF8FAFC);
  static const Color ombrePortee = Color(0xFFE2E8F0);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Connexion Sinistre',
      theme: ThemeData(
        scaffoldBackgroundColor: fondLuminuex,
        primaryColor: bleuPrincipal,
        colorScheme: ColorScheme.light(
          primary: bleuPrincipal,
          secondary: bleuLuminuex,
          surface: Colors.white,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: ombrePortee),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: ombrePortee),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: bleuPrincipal, width: 2),
          ),
        ),
        textTheme: ThemeData.light().textTheme.copyWith(
              headlineLarge: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: bleuOmbre,
              ),
              titleMedium: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: bleuOmbre,
              ),
            ),
      ),
      home: const SplashScreen(),
    );
  }
}
