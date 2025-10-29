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
    }catch(e) {
      rethrow;
    }
    
  }
  Future<void> addTeacher(Teacher teacher) async {
    try {
      await teacherRepo.addTeacher(teacher);
    }catch(e) {
      rethrow;
    }
    
  }
  Future<void> updateTeacher(Teacher teacher) async {
    try {
      await teacherRepo.updateTeacher(teacher);
    }catch(e) {
      rethrow;
    }
  }
  Future<void> deleteTeacher(Teacher teacher) async {
    try {
      await teacherRepo.deleteTeacher(teacher);
    }catch(e) {
      rethrow;
    }
    
  }
  Future<void> insertTeachers(List<Teacher> teachers) async {
    try {
      await teacherRepo.insertTeachers(teachers);
    }catch(e) {
      rethrow;
    }
    
  }
  Future<Teacher?> getTeacherByEmail(String email) async {
    try {
      return await teacherRepo.getTeacherByEmail(email);
    }catch(e) {
      rethrow;
    }
    
  }
}

final teacherNotifierProvider =
    AsyncNotifierProvider<TeacherNotifier, List<Teacher>>(
      () => TeacherNotifier(),
    );
