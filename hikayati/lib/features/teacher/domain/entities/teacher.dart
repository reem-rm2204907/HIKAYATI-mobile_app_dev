import 'package:floor/floor.dart';

@Entity(tableName: "teachers")
class Teacher {
  @PrimaryKey(autoGenerate: true)
  int? teacherId;
  final String name;
  final String email;
  final String department;
  final String password;

  Teacher({
    required this.department,
    required this.name,
    required this.email,
    this.teacherId,
    required this.password,
  });
}
