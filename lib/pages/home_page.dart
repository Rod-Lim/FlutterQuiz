import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mode_quizz/components/button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Appuyer pour commencer le quizz'),
            SizedBox(height: 15),
            Button(
              text: "Commencer",
              onTap: () {
                context.push("/quiz");
              }
            ),
            SizedBox(height: 15),
            Button(
              text: "Voir scores",
              onTap: () {
                context.push("/scores");
              }
            )
          ],
        ),
      ),
    );
  }
}
