import 'package:hikayati/core/data/databases/daos/teacher_dao.dart';
import 'package:hikayati/features/teacher/domain/contracts/teacher_repo.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

class TeacherLocalDb implements TeacherRepo {
  final TeacherDao _teacherDao;

  TeacherLocalDb(this._teacherDao);

  @override
  Future<void> addTeacher(Teacher teacher) => _teacherDao.addTeacher(teacher);

  @override
  Future<void> deleteTeacher(Teacher teacher) =>
      // TODO: implement deleteTeacher
      _teacherDao.deleteTeacher(teacher);

  @override
  Future<Teacher?> getTeacherById(int id) =>
      // TODO: implement getTeacherById
      _teacherDao.getTeacherById(id);

  @override
  Future<List<Teacher>> getTeachers() =>
      // TODO: implement getTeachers
      _teacherDao.getTeachers();

  @override
  Future<void> updateTeacher(Teacher teacher) =>
      // TODO: implement updateTeacher
      _teacherDao.updateTeacher(teacher);
      
  @override
    Future<void> insertTeachers(List<Teacher> teachers) => _teacherDao.insertTeachers(teachers);
    
      @override
      Future<Teacher?> getTeacherByEmail(String email) => _teacherDao.getTeacherByEmail(email);
}
