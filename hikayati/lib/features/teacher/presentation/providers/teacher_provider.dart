import 'dart:async';
import 'package:hikayati/core/data/databases/database_provider.dart';
import 'package:hikayati/features/quiz/data/repositories/quiz_local_db.dart';
import 'package:hikayati/features/quiz/domain/contracts/quiz_repository.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/teacher/data/repositories/teacher_local_db.dart';
import 'package:hikayati/features/teacher/domain/contracts/teacher_repo.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

class TeacherNotifier extends AsyncNotifier<List<Teacher>> {
  late TeacherRepo teacherRepo;

  @override
  Future<List<Teacher>> build() async {
    final database=await ref.read(databaseProvider.future);
    teacherRepo=TeacherLocalDb(database.teacherDao);
    return await teacherRepo.getTeachers();
  }

  Future<void> addTeacher(Teacher teacher) async{
    await teacherRepo.addTeacher(teacher);
    state=AsyncData(await teacherRepo.getTeachers());
  }

}

final teacherNotifierProvider=AsyncNotifierProvider<TeacherNotifier,List<Teacher>>(()=>TeacherNotifier());


