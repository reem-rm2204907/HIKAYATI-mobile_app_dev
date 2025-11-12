import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

final selectedAnswersProvider = StateProvider.autoDispose<Map<int, int>>(
  (ref) => {},
);

class QuizesPage extends ConsumerStatefulWidget {
  final int storyId;
  final String storyTitle;
  final Story story;
  final UserRole role;

  const QuizesPage({
    super.key,
    required this.storyId,
    required this.storyTitle,
    required this.story,
    required this.role,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _QuizesPageState();
}

class _QuizesPageState extends ConsumerState<QuizesPage> {
  @override
  void initState() {
    super.initState();
    Future(() {
      ref.read(quizNotifierProvider.notifier).allQuestion();
    });
  }

  Future<void> _deleteQuestion(
    BuildContext context,
    WidgetRef ref,
    Question question,
  ) async {
    await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Question'),
        content: Text(
          'Are you sure you want to delete "${question.questionStatement}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    await ref.read(quizNotifierProvider.notifier).deleteQuestion(question);
    ref.invalidate(quizNotifierProvider);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Question deleted'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _submitScore(BuildContext context, List<QuizStateData> questions) {
    final sel = ref.read(selectedAnswersProvider);
    int correct = 0;
    final total = questions.length;

    for (final item in questions) {
      final qId = item.question.questionId!;
      final selectedId = sel[qId];
      final correctId = item.answers
          .firstWhere((Answer a) => a.isCorrectOption)
          .answerId;
      if (selectedId == correctId) correct++;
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

  @override
  Widget build(BuildContext context) {
    final questionsAsync = ref.watch(quizNotifierProvider);
    final selectedMap = ref.watch(selectedAnswersProvider);

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            widget.storyTitle,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        backgroundColor: Colors.brown[200],
      ),
      body: questionsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (List<QuizStateData> data) {
          final questions = data
              .where((q) => q.question.storyId == widget.storyId)
              .toList();

          if (questions.isEmpty) {
            return const Center(child: Text('No Questions yet.'));
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: questions.length,
                  itemBuilder: (context, index) {
                    final item = questions[index];
                    final qId = item.question.questionId!;
                    final int? groupValue = selectedMap[qId];

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 18,
                                    backgroundColor: Colors.brown[100],
                                    child: Text("${index + 1}"),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      item.question.questionStatement,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  if (widget.role == UserRole.teacher)
                                    InkWell(
                                      onTap: () {
                                        final correctAns = item.answers
                                            .firstWhere(
                                              (Answer a) => a.isCorrectOption,
                                            );
                                        context.pushNamed(
                                          'AddorEditQuiz',
                                          extra: {
                                            'story': widget.story,
                                            'storyId': widget.story.storyId,
                                            'q': item.question,
                                            'ans': item.answers,
                                          },
                                        );
                                      },
                                      child: Icon(
                                        Icons.edit,
                                        color: Colors.brown,
                                      ),
                                    ),
                                  if (widget.role == UserRole.teacher)
                                    InkWell(
                                      onTap: () => _deleteQuestion(
                                        context,
                                        ref,
                                        item.question,
                                      ),
                                      child: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),

                              if (widget.role == UserRole.student)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: item.answers.map((Answer a) {
                                    return RadioListTile<int>(
                                      value: a.answerId!,
                                      groupValue: groupValue,
                                      onChanged: (option) {
                                        ref
                                            .read(
                                              selectedAnswersProvider.notifier,
                                            )
                                            .update((prevMap) {
                                              final value = Map<int, int>.from(
                                                prevMap,
                                              );
                                              value[qId] = option!;
                                              return value;
                                            });
                                      },
                                      title: Text(a.answerText),
                                    );
                                  }).toList(),
                                )
                              else
                                Builder(
                                  builder: (_) {
                                    final correctId = item.answers
                                        .firstWhere(
                                          (Answer x) => x.isCorrectOption,
                                        )
                                        .answerId!;
                                    return RadioGroup<int>(
                                      groupValue: correctId,
                                      onChanged: (value) {},
                                      child: Column(
                                        children: item.answers.map((a) {
                                          return ListTile(
                                            leading: Radio<int>(
                                              value: a.answerId!,
                                              groupValue: correctId,
                                              onChanged: null,
                                            ),
                                            title: Text(a.answerText),
                                          );
                                        }).toList(),
                                      ),
                                    );
                                  },
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 22),
              if (widget.role == UserRole.student)
                ElevatedButton(
                  onPressed: () => _submitScore(context, questions),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown[200],
                  ),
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
      floatingActionButton: widget.role == UserRole.teacher
          ? FloatingActionButton.extended(
              onPressed: () async {
                await context.pushNamed(
                  'AddorEditQuiz',
                  extra: {
                    'story': widget.story,
                    'storyId': widget.story.storyId,
                  },
                );
                ref.invalidate(quizNotifierProvider);
              },
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text(
                "Add Questions",
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.brown[200],
            )
          : null,
    );
  }
}
