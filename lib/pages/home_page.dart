import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mode_quizz/components/button.dart';
import 'package:mode_quizz/providers/score_provider.dart';

class HomePage extends ConsumerStatefulWidget  {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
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
                // ignore: unused_result
                ref.refresh(scoreProvider);
                context.push("/scores");
              }
            )
          ],
        ),
      ),
    );
  }
}
