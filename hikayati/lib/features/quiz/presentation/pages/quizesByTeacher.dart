import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class Quizesbyteacher extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final questionsAsync = ref.watch(quizNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(storyTitle)),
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
              Text('Error loading quiz', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(error.toString(), textAlign: TextAlign.center, style: const TextStyle(color: Colors.red)),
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
          final questions = data.where((q) => q.question.storyId == storyId).toList();

          if (questions.isEmpty) {
            return const Center(child: Text('No Questions yet.\nTap + to add one.'));
          }

          return ListView.builder(
            itemCount: questions.length,
            itemBuilder: (context, index) {
              final q = questions[index];
              final correctAns = q.answers.firstWhere((a) => a.isCorrectOption);
              final correctId = correctAns.answerId!;

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            child: Text("${index + 1}"),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              q.question.questionStatement,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          //read only that shows for the teacher the correct option that he chose 
                          RadioGroup<int>(
                            groupValue: correctId,
                            onChanged: (value) {
                              // read-only
                            },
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
      floatingActionButton: 
      role == UserRole.student
     ? null
    : FloatingActionButton.extended(
        onPressed: () async {
          await context.pushNamed(
            'QuizPage',
            extra: {
              'story': story,
            },
          );
          ref.invalidate(quizNotifierProvider);
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Add Questions", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
