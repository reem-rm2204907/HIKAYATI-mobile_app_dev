import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/features/quiz/presentation/providers/question_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/answer_provider.dart';

class Quizesbyteacher extends ConsumerWidget {
  final int quizId;
  final String storyTitle;
  final int storyId;

  const Quizesbyteacher({
    super.key,
    required this.quizId,
    required this.storyTitle,
    required this.storyId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(questionNotifierProvider, (previous, next) {});

    Future.microtask(() {
      final state = ref.read(questionNotifierProvider);
      if (state is AsyncData && state.value!.isEmpty) {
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
            return const Center(
              child: Text('No Questions yet.\nTap + to add one.'),
            );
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
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        q.questionStatement,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      
                      const SizedBox(height: 5),
                      answersState.when(
                        loading: () => Text("Loading answers..."),
                        error: (e, _) => Text("Error loading answers: $e"),
                        data: (answers) {
                          if (answers.isEmpty) return Text("No answers");

                          //the list of options
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: answers
                                .map((a) => Text("- ${a.answerText}"))
                                .toList(),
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
          await context.push('/QuizPage', extra: {
            'quizId': quizId,
            'title': storyTitle,
            'storyId': storyId,
          });

          ref.invalidate(questionNotifierProvider);
          await ref.read(questionNotifierProvider.notifier).allQuestion();
        },
        icon: Icon(Icons.add, color: Colors.white,),
        label: Text("Add Questions", style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
