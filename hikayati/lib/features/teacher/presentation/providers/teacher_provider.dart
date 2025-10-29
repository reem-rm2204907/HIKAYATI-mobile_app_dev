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

  Future<Teacher?> getTeacherById(int id) async {
    return await teacherRepo.getTeacherById(id);
  }
  Future<void> addTeacher(Teacher teacher) async {
    await teacherRepo.addTeacher(teacher);
  }
  Future<void> updateTeacher(Teacher teacher) async {
    await teacherRepo.updateTeacher(teacher);
  }
  Future<void> deleteTeacher(Teacher teacher) async {
    await teacherRepo.deleteTeacher(teacher);
  }
  Future<void> insertTeachers(List<Teacher> teachers) async {
    await teacherRepo.insertTeachers(teachers);
  }
  Future<Teacher?> getTeacherByEmail(String email) async {
    return await teacherRepo.getTeacherByEmail(email);
  }
}

final teacherNotifierProvider =
    AsyncNotifierProvider<TeacherNotifier, List<Teacher>>(
      () => TeacherNotifier(),
    );
