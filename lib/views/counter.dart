import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Vous avez appuyé $_counter fois sur le bouton !'),
            ElevatedButton(
              onPressed: _incrementCounter,
              child: Text('Increment'),
            )
          ],
        ),
      ),
    );
  }
}
