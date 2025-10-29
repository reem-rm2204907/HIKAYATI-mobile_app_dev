import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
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
    // final quizDataAsyn = ref.watch(quizNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Quiz: story"),),
      body: Card(
        
      ),
    );
  }
}
