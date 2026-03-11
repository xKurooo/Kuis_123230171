import 'package:flutter/material.dart';
import 'pages/LoginPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Game App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Warna utama: dark navy (terinspirasi dari referensi)
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 91, 200, 41),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const LoginPage(), // Halaman pertama = Login
    );
  }
}