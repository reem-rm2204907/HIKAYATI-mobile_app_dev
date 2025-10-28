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

  Future<void> addQuestion(StoryQuiz quiz) async {
    await quizRepository.addQuestion(quiz);
    state = AsyncData(await quizRepository.getQuizes());
  }

  Future<void> editQuestion(StoryQuiz quiz) async{
    await quizRepository.editQuestion(quiz);
    state = AsyncData(await quizRepository.getQuizes());
  }

   Future<void> saveQuiz(StoryQuiz quiz) async{
    await quizRepository.saveQuiz(quiz);
    state=AsyncData(await quizRepository.getQuizes());
  } 
  
  Future<void> uploadQuiz(StoryQuiz quiz) async {
    await quizRepository.uploadQuiz(quiz);
    state=AsyncData(await quizRepository.getQuizes());
  }
  
  Future<List<StoryQuiz>> getQuizes() async{
    final list = await quizRepository.getQuizes();
    state=AsyncData(list);
    return list; 
  }
  
  Future<int?> getCorrectAnsIndex(int quizId) async {
    return await  quizRepository.getCorrectAnsIndex(quizId);
  }



}

final quizNotifierProvider =
    AsyncNotifierProvider<QuizNotifier, List<StoryQuiz>>(() => QuizNotifier());
