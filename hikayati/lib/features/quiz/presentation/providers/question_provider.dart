import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/quiz/domain/contracts/question_repository.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/presentation/providers/question_repo_provider.dart';

class QuestionNotifier extends AsyncNotifier<List<Question>> {
  late QuestionRepository questionRepo;
  @override
  Future<List<Question>> build() async {
    questionRepo = await ref.read(questionRepoProvider.future);
    return await questionRepo.getQuestions();
  }

   Future<void> allQuestion() async {
    //publishe and not published stories
    state = const AsyncLoading();
    try {
      final stories = await questionRepo.getQuestions();
      state = AsyncData(stories);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> addQuestion(Question question) async {
    state = const AsyncLoading();
    try {
      await questionRepo.addQuestion(question);
      state = AsyncData(await questionRepo.getQuestions());
    } catch (err, stackTrace) {
      state = AsyncError(err, stackTrace);
    }
  }

  Future<void> deleteQuestion(Question question) async {
    state = const AsyncLoading();
    try {
      await questionRepo.deleteQuestion(question);
      state = AsyncData(await questionRepo.getQuestions());
    } catch (err, stackTrace) {
      state = AsyncError(err, stackTrace);
    }
  }

  Future<Question?> getQuestionById(int questionId) async {
    try {
      return await questionRepo.getQuestionById(questionId);
    } catch (err, stackTrace) {
      state = AsyncError(err, stackTrace);
      return null;
    }
  }

  Future<List<Question>> getQuestionsForQuiz(int quizId) async {
    try {
      return await questionRepo.getQuestionsForQuiz(quizId);
    } catch (err, stackTrace) {
      state = AsyncError(err, stackTrace);
      return [];
    }
  }

  Future<void> editQuestion(Question question) async {
    state = const AsyncLoading();
    try {
      await questionRepo.editQuestion(question);
      state = AsyncData(await questionRepo.getQuestions());
    } catch (err, stackTrace) {
      state = AsyncError(err, stackTrace);
    }
  }
}

final questionNotifierProvider =
    AsyncNotifierProvider<QuestionNotifier, List<Question>>(
      () => QuestionNotifier(),
    );
