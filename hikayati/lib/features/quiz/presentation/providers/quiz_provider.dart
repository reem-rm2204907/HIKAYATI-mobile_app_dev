import 'dart:async';
import 'package:hikayati/core/data/databases/database_provider.dart';
import 'package:hikayati/features/quiz/data/repositories/quiz_local_db.dart';
import 'package:hikayati/features/quiz/domain/contracts/quiz_repository.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class QuizNotifier extends AsyncNotifier<List<StoryQuiz>> {
  late QuizRepository quizRepository;

  @override
  Future<List<StoryQuiz>> build() async {
    final database = await ref.read(databaseProvider.future);
    quizRepository = QuizLocalDb(database.quizDao);
    return await quizRepository.getQuizes();
  }

  Future<void> addQuiz(StoryQuiz quiz) async {
    await quizRepository.addQuestion(quiz);
    state = AsyncData(await quizRepository.getQuizes());
  }
}

final quizNotifierProvider =
    AsyncNotifierProvider<QuizNotifier, List<StoryQuiz>>(() => QuizNotifier());
