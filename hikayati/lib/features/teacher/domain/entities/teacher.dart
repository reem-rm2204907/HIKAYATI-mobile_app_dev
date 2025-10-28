import 'package:floor/floor.dart';

@Entity(tableName: "teachers")
class Teacher {
  @PrimaryKey(autoGenerate: true)
  int? id;
  final String name;
  final String email;
  final String department;

  Teacher({
    required this.department,
    required this.name,
    required this.email,
    this.id,
  });

  factory Teacher.fromJson(Map<String, dynamic> json) {
    return Teacher(
      department: json['department'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      id: json['id'] as int,
    );
  }

  Map<String,dynamic> toJson(){
    return {
      "id" : id,
      "department": department,
      "name" : name,
      "email" : email,
    };
  }
}
