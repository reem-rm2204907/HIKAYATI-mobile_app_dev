import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/data/databases/database_provider.dart';
import 'package:hikayati/features/quiz/data/repositories/answer_local_db.dart';
import 'package:hikayati/features/quiz/domain/contracts/answer_repository.dart';


final answerRepoProvider = FutureProvider<AnswerRepository>((ref) async {
  final db = await ref.watch(databaseProvider.future);
  return AnswerLocalDb(db.answerDao);
});