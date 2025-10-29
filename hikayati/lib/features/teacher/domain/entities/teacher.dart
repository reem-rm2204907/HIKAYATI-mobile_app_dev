import 'package:floor/floor.dart';

@Entity(tableName: "teachers")
class Teacher {
  @PrimaryKey(autoGenerate: true)
  int? id;
  final String name;
  final String email;
  final String department;
  final String password;

  Teacher({
    required this.department,
    required this.name,
    required this.email,
    this.id,
    required this.password,
  });
}
