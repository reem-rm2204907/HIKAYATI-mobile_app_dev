import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

final selectedAnswersProvider = StateProvider<Map<int, int>>((ref) => {});

class StudentsQuizPage extends ConsumerStatefulWidget {
  final int storyId;
  final String storyTitle;
  final Story story;

  const StudentsQuizPage({
    super.key,
    required this.storyId,
    required this.storyTitle,
    required this.story,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _StudentQuizPageState();
}

class _StudentQuizPageState extends ConsumerState<StudentsQuizPage> {
  @override
  void initState() {
    super.initState();
    Future(() {
      ref.read(quizNotifierProvider.notifier).allQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {
    final questionsAsync = ref.watch(quizNotifierProvider);
    final selectedMap = ref.watch(selectedAnswersProvider); 

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(widget.storyTitle)),
        backgroundColor: Colors.blue,
      ),
      body: questionsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text(error.toString())),
        data: (data) {
          final questions = data
              .where((q) => q.question.storyId == widget.storyId)
              .toList();

          if (questions.isEmpty) {
            return const Center(
              child: Text('No Questions yet.\n teacher will add them soon...'),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: questions.length,
                  itemBuilder: (context, index) {
                    final item = questions[index];
                    final qId = item.question.questionId!;
                    final groupValue = selectedMap[qId]; 

                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                CircleAvatar(radius: 18, child: Text("${index + 1}")),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      item.question.questionStatement,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: item.answers.map((a) {
                                return RadioListTile<int>(
                                  value: a.answerId!,
                                  groupValue: groupValue,
                                  onChanged: (option) {
                                    //update the provider state
                                    ref.read(selectedAnswersProvider.notifier).update((prevMap) {
                                      final value = Map<int, int>.from(prevMap);
                                      value[qId] = option!;
                                      return value;
                                    });
                                  },
                                  title: Text(a.answerText),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 22),
              ElevatedButton(
                onPressed: () {
                  final selected = ref.read(selectedAnswersProvider);
                  int correct = 0;
                  final total = questions.length;

                  for (final answer in questions) {
                    final qId = answer.question.questionId!;
                    final selectedId = selected[qId];
                    final correctId = answer.answers.firstWhere((a) => a.isCorrectOption).answerId;
                    if (selectedId == correctId) {
                      correct++;
                    }
                  }
                  showDialog(
                    context: context,
                    builder: (c) => AlertDialog(
                      title: const Text('Your Score'),
                      content: Text('You scored $correct out of $total'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(c).pop();
                            context.go('/');
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                }, //end of the onPressed
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text("Submit Quiz", style: TextStyle(color: Colors.white)),
              ),
              const SizedBox(height: 60),
            ],
          );
        },
      ),
    );
  }
}
