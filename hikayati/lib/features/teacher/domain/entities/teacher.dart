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

  factory Teacher.fromJson(Map<String, dynamic> json) {
    return Teacher(
      teacherId: json['teacherId'] as int?,
      name: json['name'] as String,
      email: json['email'] as String,
      department: json['department'] as String,
      password: json['password'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'teacherId': teacherId,
      'name': name,
      'email': email,
      'department': department,
      'password': password,
    };
  }

  Teacher copyWith({
    int? int,
    String? name,
    String? email,
    String? department,
    String? password,
  }) {
    return Teacher(
      department: department ?? this.department,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}
