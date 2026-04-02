import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mode_quizz/providers/score_provider.dart';

class ScorePage extends ConsumerStatefulWidget {
  const ScorePage({super.key});

  @override
  ConsumerState<ScorePage> createState() => _ScorePageState();
}

class _ScorePageState extends ConsumerState<ScorePage> {
  @override
  Widget build(BuildContext context) {
    final scoresAsync = ref.watch(scoreProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Leaderboard")),
      body: scoresAsync.when(
        data: (scores) {
          if (scores.isEmpty) {
            return const Center(child: Text("Aucun score"));
          }

          return ListView.builder(
            itemCount: scores.length,
            itemBuilder: (context, index) {
              final score = scores[index];

              return ListTile(
                leading: Text("#${index + 1}"),
                title: Text(score.userName),
                trailing: Text(score.score.toString()),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Erreur: $e")),
      ),
    );
  }
}