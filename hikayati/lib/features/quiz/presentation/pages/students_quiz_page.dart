import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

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
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _StudentQuizPageState();
}

class _StudentQuizPageState extends ConsumerState<StudentsQuizPage> {

  final Map<dynamic, dynamic> _selectedAnswer = {};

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

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(widget.storyTitle)),
        backgroundColor: Colors.blue,
      ),
      body: questionsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error loading quiz',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(error.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => ref.invalidate(quizNotifierProvider),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (data) {
          final questions =
              data.where((q) => q.question.storyId == widget.storyId).toList();

          if (questions.isEmpty) {
            return const Center(
              child: Text('No Questions yet.\n teacher will add them soon...'),
            );
          }

          void checkCorrectAnswer() {
            int correct = 0;
            int total = questions.length;

            for (final q in questions) {
              final qId = q.question.questionId;

              final selectedId = _selectedAnswer[qId];

              final correctList = q.answers.where((a) => a.isCorrectOption).toList();

              final correctId = correctList.first.answerId;

              if (selectedId == correctId) {
                correct += 1;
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
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: questions.length,
                  itemBuilder: (context, index) {
                    final q = questions[index];
                    final qId = q.question.questionId!;
                    final groupValue = _selectedAnswer[qId];

                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 18,
                                  child: Text("${index + 1}"),
                                ),
                                const SizedBox(width: 8),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    q.question.questionStatement,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: q.answers.map((a) {
                                return RadioListTile<int>(
                                  value: a.answerId!,
                                  groupValue: groupValue,
                                  onChanged: (v) {
                                    setState(() {
                                      _selectedAnswer[qId] = v!;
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
                  checkCorrectAnswer(); 
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text(
                  "Submit Quiz",
                  style: TextStyle(color: Colors.white),
                ),
              ),

              const SizedBox(height: 16),
            ],
          );
        },
      ),
    );
  }
}
