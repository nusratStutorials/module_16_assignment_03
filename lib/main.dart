import 'package:flutter/material.dart';
import 'homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course App',
      // Defined theme color here so we don't have to repeat it
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xffF4F6FA),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

