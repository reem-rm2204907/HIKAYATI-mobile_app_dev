import 'package:hikayati/core/data/databases/daos/teacher_dao.dart';
import 'package:hikayati/features/teacher/domain/contracts/teacher_repo.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

class TeacherLocalDb implements TeacherRepo {
  final TeacherDao _teacherDao;

  TeacherLocalDb(this._teacherDao);

  @override
  Future<void> addTeacher(Teacher teacher) async {
    return await _teacherDao.addTeacher(teacher);
  }

  @override
  Future<void> deleteTeacher(Teacher teacher) async {
    return await _teacherDao.deleteTeacher(teacher);
  }

  @override
  Future<List<Teacher>> getTeachers() async {
    return await _teacherDao.getTeachers();
  }

  @override
  Future<void> updateTeacher(Teacher teacher) async {
    return await _teacherDao.updateTeacher(teacher);
  }

  @override
  Future<void> insertTeachers(List<Teacher> teachers) async {
    return await _teacherDao.insertTeachers(teachers);
  }

  @override
  Future<Teacher?> getTeacherByEmail(String email) async {
    return await _teacherDao.getTeacherByEmail(email);
  }

  @override
  Future<Teacher?> getTeacherById(int teacherId) async {
    return await _teacherDao.getTeacherById(teacherId);
  }
}
