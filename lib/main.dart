import 'package:flutter/material.dart';
import 'package:mon_app/views/counter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const Counter(),
    );
  }
}
