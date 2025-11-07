// import 'dart:async';
// import 'package:flutter/widgets.dart';
// import 'package:hikayati/features/quiz/domain/contracts/quiz_repository.dart';
// import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:hikayati/features/quiz/presentation/providers/quiz_repo_provider.dart';

// class QuizNotifier extends AsyncNotifier<List<StoryQuiz>> {
//   late QuizRepository quizRepository;

//   @override
//   Future<List<StoryQuiz>> build() async {
//     quizRepository = await ref.read(quizRepoProvider.future);
//     return await quizRepository.getQuizes();
//   }

//   Future<void> saveQuiz(StoryQuiz quiz) async {
//     state = const AsyncLoading();
//     try {
//       await quizRepository.saveQuiz(quiz);
//       state = AsyncData(await quizRepository.getQuizes());
//     } catch (err, stackTrace) {
//       state = AsyncError(err, stackTrace);
//     }
//   }

//   Future<void> uploadQuiz(StoryQuiz quiz) async {
//     state = const AsyncLoading();
//     try {
//       await quizRepository.uploadQuiz(quiz);
//       state = AsyncData(await quizRepository.getQuizes());
//     } catch (err, stackTrace) {
//       state = AsyncError(err, stackTrace);
     
//     }
//   }

//    Future<StoryQuiz?> getQuizById(int quizId) async {
//     try {
//       return await quizRepository.getQuizById(quizId);
//     } catch (err, st) {
//       state = AsyncError(err, st);
//       return null;
//     }
//   }
// }


// final quizNotifierProvider =
//     AsyncNotifierProvider<QuizNotifier, List<StoryQuiz>>(() => QuizNotifier());
