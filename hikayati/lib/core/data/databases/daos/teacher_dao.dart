import 'package:floor_annotation/floor_annotation.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

@dao
abstract class TeacherDao {
  @Query("SELECT * FROM teachers")
  Future<List<Teacher>> getTeachers();

  @Query("SELECT * FROM teachers WHERE teacherId=:teacherId")
  Future<Teacher?> getTeacherById(int teacherId);

  @insert
  Future<void> addTeacher(Teacher teacher);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertTeachers(List<Teacher> teachers);

  @update
  Future<void> updateTeacher(Teacher teacher);

  @delete
  Future<void> deleteTeacher(Teacher teacher);

  @Query("SELECT * FROM teachers WHERE email=:email")
  Future<Teacher?> getTeacherByEmail(String email);
  
}
