import 'package:floor/floor.dart';

@Entity(tableName: "teachers")
class Teacher {
  @PrimaryKey(autoGenerate: true)
  final String id;
  final String name;
  final String email;
  final String department;

  Teacher({
    required this.department,
    required this.name,
    required this.id,
    required this.email,
  });
}
