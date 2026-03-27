import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeData themeData = ThemeData(
      colorSchemeSeed: Colors.lightBlue,
      useMaterial3: false,
    );

    return MaterialApp(
      home: Scaffold(body: Text('Hello, World!')),
      theme: themeData,
    );
  }
}
