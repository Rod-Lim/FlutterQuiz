import 'package:flutter/material.dart';
import 'views/gamemodeSelection.dart';
import 'views/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const ModeSelection(),
    );
  }
}
