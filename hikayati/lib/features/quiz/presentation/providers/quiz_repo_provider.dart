// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:hikayati/core/data/databases/database_provider.dart';
// import 'package:hikayati/features/quiz/data/repositories/answer_local_db.dart';
// import 'package:hikayati/features/quiz/data/repositories/question_local_db.dart';
// import 'package:hikayati/features/quiz/data/repositories/quiz_local_db.dart';
// import 'package:hikayati/features/quiz/domain/contracts/answer_repository.dart';
// import 'package:hikayati/features/quiz/domain/contracts/question_repository.dart';
// import 'package:hikayati/features/quiz/domain/contracts/quiz_repository.dart';

// final quizRepoProvider = FutureProvider<QuizRepository>((ref) async {
//   final db = await ref.watch(databaseProvider.future);
//   return QuizLocalDb(db.quizDao);
// });

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:hikayati/core/data/databases/database_provider.dart';
// import 'package:hikayati/features/quiz/data/repositories/answer_local_db.dart';
// import 'package:hikayati/features/quiz/data/repositories/question_local_db.dart';
// import 'package:hikayati/features/quiz/domain/contracts/answer_repository.dart';
// import 'package:hikayati/features/quiz/domain/contracts/question_repository.dart';

// final questionRepoProvider = FutureProvider<QuestionRepository>((ref) async {
//   final db = await ref.watch(databaseProvider.future);
//   return QuestionLocalDb(db.questionDao);
// });


// final answerRepoProvider = FutureProvider<AnswerRepository>((ref) async {
//   final db = await ref.watch(databaseProvider.future);
//   return AnswerLocalDb(db.answerDao);
// });
