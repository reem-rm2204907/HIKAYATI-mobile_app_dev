import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

abstract class TeacherRepo {
  Future<List<Teacher>> getTeachers();
  Future<Teacher?> getTeacherById(int teacherId);
  Future<void> addTeacher(Teacher teacher);
  Future<void> updateTeacher(Teacher teacher);
  Future<void> deleteTeacher(Teacher teacher);
  Future<void> insertTeachers(List<Teacher> teachers);
  Future<Teacher?> getTeacherByEmail(String email); 
}
