import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/teacher/domain/contracts/teacher_repo.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';
import 'package:hikayati/features/teacher/presentation/providers/teacher_repo_provider.dart';

class TeacherNotifier extends AsyncNotifier<List<Teacher>> {
  late final TeacherRepo teacherRepo;

  @override
  Future<List<Teacher>> build() async {
    teacherRepo = await ref.read(teacherRepoProvider.future);
    return await teacherRepo.getTeachers();
  }

  // Future<void> addTeacher(Teacher teacher) async{
  //   await teacherRepo.addTeacher(teacher);
  //   state=AsyncData(await teacherRepo.getTeachers());
  // }
}

final teacherNotifierProvider =
    AsyncNotifierProvider<TeacherNotifier, List<Teacher>>(
      () => TeacherNotifier(),
    );
