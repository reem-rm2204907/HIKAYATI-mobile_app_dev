
import 'package:hikayati/features/teacher/data/repositories/teacher_local_db.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

class TeacherLogin {
  final TeacherLocalDb _teacherLocalDb;
  TeacherLogin(this._teacherLocalDb);

  Future<Teacher?> authenticateTeacher(String email, String password) async {
    Teacher? teacher = await _teacherLocalDb.getTeacherByEmail(email);
    return teacher?.password == password ? teacher : null;
  }
  
}
