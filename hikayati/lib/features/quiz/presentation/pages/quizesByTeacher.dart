import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/features/quiz/presentation/providers/question_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/answer_provider.dart';

class Quizesbyteacher extends ConsumerWidget {
  final int? storyId;
  final String? storyTitle;

  const Quizesbyteacher({
    super.key,
    this.storyId,
    this.storyTitle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizesAsync = ref.watch(quizNotifierProvider);
    final questionsAsync = ref.watch(questionNotifierProvider);
    final answersAsync = ref.watch(answerNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(storyTitle ?? 'Story')),
        backgroundColor: Colors.blue,
      ),

    
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push('/QuizPage', extra: {
            'storyId': storyId,
            'storyTitle': storyTitle,
          });
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Questions'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
    );
  }
}
