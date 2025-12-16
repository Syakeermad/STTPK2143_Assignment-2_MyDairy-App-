import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyDairyApp());
}

class MyDairyApp extends StatelessWidget {
  const MyDairyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyDairy', // App name [cite: 1]
      theme: ThemeData(
        // Making it look like a diary with a simple color scheme
        primarySwatch: Colors.blue,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const HomeScreen(), // Points to the list page
    );
  }
}
