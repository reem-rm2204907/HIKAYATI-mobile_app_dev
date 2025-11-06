import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/features/quiz/presentation/providers/question_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/answer_provider.dart';

class Quizesbyteacher extends ConsumerWidget {
  final int quizId;
  final int storyId;
  final String storyTitle;

  const Quizesbyteacher({
    super.key,
    required this.quizId,
    required this.storyId,
    required this.storyTitle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future.microtask(() {
      final state = ref.read(questionNotifierProvider);
      if (state is AsyncData && (state.value ?? const []).isEmpty) {
        ref.read(questionNotifierProvider.notifier).allQuestion();
      }
    });

    final questionsAsync = ref.watch(questionNotifierProvider);
    final answersAsync = ref.read(answerNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(storyTitle)),
        backgroundColor: Colors.blue,
      ),
      body: questionsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text("Error: $err")),
        data: (data) {
          final questions = data.where((q) => q.quizId == quizId).toList();
          if (questions.isEmpty) {
            return const Center(child: Text('No Questions yet.\nTap + to add one.'));
          }
          return ListView.builder(
            itemCount: questions.length,
            itemBuilder: (context, i) {
              final q = questions[i];
              final qId = q.questionId!;
              answersAsync.getAnswersForQuestion(qId);
              final answersState = ref.watch(answerNotifierProvider);
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(q.questionStatement, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      answersState.when(
                        loading: () => const Text("Loading answers..."),
                        error: (e, _) => Text("Error loading answers: $e"),
                        data: (answers) {
                          if (answers.isEmpty) return const Text("No answers");
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: answers.map((a) => Text("- ${a.answerText}")).toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await context.pushNamed('QuizPage', extra: {
            'quizId' : quizId,
            'storyId': storyId,
          });
          ref.invalidate(questionNotifierProvider);
          await ref.read(questionNotifierProvider.notifier).allQuestion();
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Add Questions", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
