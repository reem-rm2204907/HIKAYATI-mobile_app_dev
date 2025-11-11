import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/quiz/domain/contracts/quiz_repository.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_repo_provider.dart';

class QuizStateData {
  final Question question;
  final List<Answer> answers;

  QuizStateData({required this.question, required this.answers});
}

class QuizNotifier extends AsyncNotifier<List<QuizStateData>> {
  late QuizRepository quizRepo;

  @override
  Future<List<QuizStateData>> build() async {
    quizRepo = await ref.read(quizRepoProvider.future);
    return await _loadAll();
  }

  Future<List<QuizStateData>> _loadAll() async {
    final questions = await quizRepo.getQuestions();
    final result = <QuizStateData>[];

    for (final q in questions) {
      final answers = await quizRepo.getAnswersForQuestion(q.questionId!);
      result.add(QuizStateData(question: q, answers: answers));
    }
    return result;
  }

  Future<void> addQuestionWithAnswers({
    required Question question,
    required List<Answer> answers,
  }) async {
    final id = await quizRepo.addQuestion(question);

    for (final a in answers) {
      await quizRepo.addAnswer(
        Answer(
          questionId: id,
          answerText: a.answerText,
          isCorrectOption: a.isCorrectOption,
        ),
      );
    }
  }

  Future<void> allQuestion() async {
    state = const AsyncLoading();
    try {
      state = AsyncData(await _loadAll());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> addQuestion(Question question) async {
    state = const AsyncLoading();
    try {
      await quizRepo.addQuestion(question);
      state = AsyncData(await _loadAll());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> deleteQuestion(Question question) async {
    state = const AsyncLoading();
    try {
      await quizRepo.deleteQuestion(question);
      state = AsyncData(await _loadAll());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<Question?> getQuestionById(int questionId) async {
    try {
      return await quizRepo.getQuestionById(questionId);
    } catch (err, st) {
      state = AsyncError(err, st);
      return null;
    }
  }

  Future<void> editQuestion(Question question) async {
    state = const AsyncLoading();
    try {
      await quizRepo.editQuestion(question);
      state = AsyncData(await _loadAll());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> getAnswersForQuestion(int questionId) async {
    try {
      await quizRepo.getAnswersForQuestion(questionId);
      state = AsyncData(await _loadAll());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<Answer?> getCorrectAnswerForQuestion(int questionId) async {
    try {
      return await quizRepo.getCorrectAnswer(questionId);
    } catch (err, st) {
      state = AsyncError(err, st);
      return null;
    }
  }

  Future<void> addAnswer(Answer answer) async {
    state = const AsyncLoading();
    try {
      await quizRepo.addAnswer(answer);
      state = AsyncData(await _loadAll());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> updateAnswer(Answer answer) async {
    state = const AsyncLoading();
    try {
      await quizRepo.updateAnswer(answer);
      state = AsyncData(await _loadAll());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<List<Answer>> getAnswersList(int questionId) async {
    try {
      return await quizRepo.getAnswersForQuestion(questionId);
    } catch (err, st) {
      state = AsyncError(err, st);
      return [];
    }
  }

 Future<void> updateboth(
    Question q,
    List<Answer> answers,
  ) async {
    state = const AsyncLoading();
    try {
      await quizRepo.updateQuestionWithAnswers(q, answers);
      state = AsyncData(await _loadAll());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }
}

final quizNotifierProvider =
    AsyncNotifierProvider<QuizNotifier, List<QuizStateData>>(
      () => QuizNotifier(),
    );
