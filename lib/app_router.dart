import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mode_quizz/pages/home_page.dart';
import 'package:mode_quizz/pages/quiz_page.dart';
import 'package:mode_quizz/pages/score_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: "/home",
    routes: [
      GoRoute(
        path: "/home",
        name: "home",
        pageBuilder: (context, state) => const MaterialPage(child: HomePage())
      ),
      GoRoute(
        path: "/quiz",
        name: "quiz",
        pageBuilder: (context, state) => const MaterialPage(child: QuizPage())
      ),
      GoRoute(
        path: "/scores",
        name: "scores",
        pageBuilder: (context, state) => const MaterialPage(child: ScorePage())
      )
    ]
  );
}