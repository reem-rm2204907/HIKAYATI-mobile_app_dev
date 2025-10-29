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
    try {
      return await teacherRepo.getTeacherById(id);
    } catch (err, st) {
      state = AsyncError(err, st);
      return null;
    }
  }

  Future<void> addTeacher(Teacher teacher) async {
    state = const AsyncLoading();
    try {
      await teacherRepo.addTeacher(teacher);
      state = AsyncData(await teacherRepo.getTeachers());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> updateTeacher(Teacher teacher) async {
    try {
      await teacherRepo.updateTeacher(teacher);
      state = AsyncData(await teacherRepo.getTeachers());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> deleteTeacher(Teacher teacher) async {
    try {
      await teacherRepo.deleteTeacher(teacher);
      state = AsyncData(await teacherRepo.getTeachers());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> insertTeachers(List<Teacher> teachers) async {
    try {
      await teacherRepo.insertTeachers(teachers);
      state = AsyncData(await teacherRepo.getTeachers());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<Teacher?> getTeacherByEmail(String email) async {
    try {
      return await teacherRepo.getTeacherByEmail(email);
    } catch (err, st) {
      state = AsyncError(err, st);
      return null;
    }
  }

  Future<Teacher?> handleLogin(String email, String password) async {
    try {
      final teacher = await teacherRepo.getTeacherByEmail(email);
      if (teacher != null && teacher.password == password) {
        return teacher;
      }
      return null;
    } catch (err, st) {
      state = AsyncError(err, st);
      return null;
    }
  }
}

final teacherNotifierProvider =
    AsyncNotifierProvider<TeacherNotifier, List<Teacher>>(
      () => TeacherNotifier(),
    );
