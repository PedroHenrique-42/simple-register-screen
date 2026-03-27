import 'package:flutter/material.dart';
import 'package:gui_simples/register_page.dart';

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

    return MaterialApp(home: RegisterPage(), theme: themeData);
  }
}
