
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/data/databases/database_provider.dart';
import 'package:hikayati/features/teacher/data/repositories/teacher_local_db.dart';
import 'package:hikayati/features/teacher/domain/contracts/teacher_repo.dart';

final teacherRepoProvider = FutureProvider<TeacherRepo>((ref) async {
  final db = await ref.watch(databaseProvider.future);
  return TeacherLocalDb(db.teacherDao);
});