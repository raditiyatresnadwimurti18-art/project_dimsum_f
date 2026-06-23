import 'package:flutter/material.dart';
import 'presentation/pages/dimsum_list_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dimsum Premium',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD32F2F), // Dimsum Deep Red/Terracotta
          primary: const Color(0xFFC62828),
          secondary: const Color(0xFFEF6C00), // Deep Amber/Orange
        ),
        scaffoldBackgroundColor: const Color(0xFFFDFDFD),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Color(0xFF212121),
        ),
      ),
      home: const DimsumListPage(),
    );
  }
}
