import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class Quizesbyteacher extends ConsumerStatefulWidget {
  final int storyId;
  final String storyTitle;
  final Story story;
  final UserRole role;

  const Quizesbyteacher({
    super.key,
    required this.storyId,
    required this.storyTitle,
    required this.story,
    required this.role,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _QuizesbyteacherState();
}

class _QuizesbyteacherState extends ConsumerState<Quizesbyteacher> {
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
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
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
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      try {
        await ref.read(quizNotifierProvider.notifier).deleteQuestion(question);
        ref.invalidate(quizNotifierProvider);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Question deleted successfully'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error deleting question: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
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
              Text(
                'Error loading quiz',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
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
          final questions = data
              .where((q) => q.question.storyId == widget.storyId)
              .toList();

          if (questions.isEmpty) {
            return const Center(
              child: Text('No Questions yet.\nTap + to add one.'),
            );
          }

          return ListView.builder(
            itemCount: questions.length,
            itemBuilder: (context, index) {
              final q = questions[index];
              final correctAns =
                  q.answers.firstWhere((a) => a.isCorrectOption);
              final correctId = correctAns.answerId!;

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 18,
                            child: Text("${index + 1}"),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              q.question.questionStatement,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),

                          InkWell(
                            onTap: () {
                            final correctAns = q.answers.firstWhere((a) => a.isCorrectOption);
                            context.pushNamed(
                              'AddorEditQuiz',
                              extra: {
                                'story': widget.story,
                                'storyId': widget.story.storyId,
                                'q': q.question,
                                'ans': correctAns,
                              },
                            );
                          },
                            child: const Icon(Icons.edit, color: Colors.blue),
                          ),

                          const SizedBox(width: 6),

                          InkWell(
                            onTap: () =>
                                _deleteQuestion(context, ref, q.question),
                            child: const Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RadioGroup<int>(
                            groupValue: correctId,
                            onChanged: (value) {},
                            child: Column(
                              children: q.answers.map((a) {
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
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: widget.role == UserRole.student
    ? null
    : FloatingActionButton.extended(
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
        backgroundColor: Colors.blue,
      ),

    );
  }
}
