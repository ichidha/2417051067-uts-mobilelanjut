import 'package:flutter/material.dart';
import 'package:uts_mola/pages/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTS Mola',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F8F8),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0E8898)),
      ),
      home: const ProfilePage(),
    );
  }
}
