import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/data/databases/database_provider.dart';
import 'package:hikayati/features/quiz/data/repositories/question_local_db.dart';
import 'package:hikayati/features/quiz/domain/contracts/question_repository.dart';

final questionRepoProvider = FutureProvider<QuestionRepository>((ref) async {
  final db = await ref.watch(databaseProvider.future);
  return QuestionLocalDb(db.questionDao);
});
