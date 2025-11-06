import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/core/navigation/app_router.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:hikayati/features/quiz/presentation/providers/answer_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/question_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/presentation/providers/sections_provider.dart';

//i'll change the edit section button in a little bit :(
class StoryDetails extends ConsumerWidget {
  final Story story;
  final UserRole role;
  bool firstTest = false;

  StoryDetails({super.key, required this.story, required this.role});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sectionsAsync = ref.watch(sectionsNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Story Details: ${role.value}",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Information\n",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 81, 81, 81),
                          fontSize: 18,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      Divider(),
                      Row(
                        children: [
                          Text(
                            "Title",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 81, 81, 81),
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.left,
                          ),
                          SizedBox(width: 10),
                          Text(
                            story.title,
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Author",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 81, 81, 81),
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.left,
                          ),
                          SizedBox(width: 10),
                          Text(
                            story.author,
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Language",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 81, 81, 81),
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.left,
                          ),
                          SizedBox(width: 10),
                          Text(
                            story.language,
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Level",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 81, 81, 81),
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.left,
                          ),
                          SizedBox(width: 10),
                          Text(
                            story.level,
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Keywords",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 81, 81, 81),
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.left,
                          ),
                          SizedBox(width: 10),
                          Text(
                            story.keywords,
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Number of Pages",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 81, 81, 81),
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.left,
                          ),
                          SizedBox(width: 10),
                          Text(
                            story.numberOfPages.toString(),
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Publication Year",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 81, 81, 81),
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.left,
                          ),
                          SizedBox(width: 10),
                          Text(
                            story.publishedYear.toString(),
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => (role == UserRole.student)
                      ? _takeQuiz(context, ref)
                      : _editQuiz(context, ref),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    (role == UserRole.student) ? "Take Quiz" : "Edit Quiz",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              if (role == UserRole.teacher)
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      context.push(AppRouter.editSection.path, extra: story);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    label: const Text(
                      "Edit Sections",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  _takeQuiz(BuildContext context, WidgetRef ref) async {
    if (firstTest) {
      final quiz = StoryQuiz(
        quizId: 1,
        storyId: 1,
        title: 'test quiz',
        numberOfQuestions: 0,
      );
      await ref.read(quizNotifierProvider.notifier).uploadQuiz(quiz);
      final q = Question(
        questionId: 1,
        quizId: quiz.quizId!,
        questionStatement: "What animal is in the hat?",
      );
      await ref.read(questionNotifierProvider.notifier).addQuestion(q);

      await ref
          .read(answerNotifierProvider.notifier)
          .addAnswer(
            Answer(
              answerId: 1,
              questionId: q.questionId!,
              answerText: "Dog",
              isCorrectOption: false,
            ),
          );
      await ref
          .read(answerNotifierProvider.notifier)
          .addAnswer(
            Answer(
              answerId: 2,
              questionId: q.questionId!,
              answerText: "Cat",
              isCorrectOption: true,
            ),
          );
      firstTest = false;
      if (context.mounted) {
        context.push(AppRouter.studentQuiz.path, extra: quiz);
      }
    }
  }

  _editQuiz(BuildContext context, WidgetRef ref) async {
    if (story.quizId == null) {
      // create new quiz
      final quiz = StoryQuiz(storyId: story.storyId!, title: story.title);
      final quizId = await ref
          .read(quizNotifierProvider.notifier)
          .uploadQuiz(quiz);
      // if (context.mounted) {
      //   context.push(
      //     '/quizesByTeacher',
      //     extra: {
      //       'quizId': quizId,
      //       'storyId': quiz.storyId,
      //       'title': story.title,
      //     },
      //   );
      // }
    }
  }
}
