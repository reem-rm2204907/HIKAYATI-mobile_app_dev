import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

abstract class TeacherRepo {
  Stream<List<Teacher>> getTeachers();
  Future<Teacher?> getTeacherById(int id);
  Future<void> addTeacher(Teacher teacher);
  Future<void> updateTeacher(Teacher teacher);
  Future<void> deleteTeacher(Teacher teacher);
}
