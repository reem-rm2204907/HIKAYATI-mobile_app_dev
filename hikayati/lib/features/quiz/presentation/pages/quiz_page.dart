import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/features/quiz/presentation/providers/question_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';

class QuizPage extends ConsumerStatefulWidget {
  final UserRole role;
  
  const QuizPage({super.key, required this.role});

  @override
  ConsumerState<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends ConsumerState<QuizPage> {
  @override
  void initState(){
    super.initState();
    Future.microtask((){
      ref.read(quizNotifierProvider.notifier).getQuizes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final quizDataAsyn = ref.watch(quizNotifierProvider);
    final questionDataAsync= ref.watch(questionNotifierProvider);
    
    if (widget.role == UserRole.student) {
      Future.microtask(() => context.go('/learnerQuizPage'));
    }else{
      Future.microtask(()=> context.go("/teacherQuizPage"));
    }

     return Scaffold(
      appBar: AppBar(
        title: const Text("Quiz: story"),
      ),

      body: quizDataAsyn.when(
        error: (error, _) => Text('Error Loading Quizzes: $error'),
        loading: () => Center(child: CircularProgressIndicator()),
        data: (quiz) {
          if (quiz.isEmpty) {
            return const Center(child: Text("No Quizzes yet"));
          }

          return questionDataAsync.when(
            error: (error, _) => Text('Error Loading Questions: $error'),
            loading: () => Center(child: CircularProgressIndicator()),
            data: (questions) {

              return ListView.builder(
                itemCount: quiz.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(quiz[index].title),
                    subtitle: Text("Total questions: ${questions.length}"),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

    
















