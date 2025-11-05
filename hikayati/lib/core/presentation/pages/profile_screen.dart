import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';
import 'package:hikayati/features/teacher/presentation/providers/current_logged_in_teacher_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teacherUser = ref.watch(currentLoggedTeacherProvider);
    final userRole = teacherUser != null ? UserRole.teacher : UserRole.student;
    return Padding(
      padding: const EdgeInsets.all(13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 15),
          CircleAvatar(
            radius: 45,
            backgroundColor: userRole == UserRole.teacher
                ? Colors.blue.shade300
                : Colors.grey,
            child: const Icon(Icons.person, size: 60, color: Colors.white),
          ),
          SizedBox(height: 15),
          Text(
            teacherUser?.name ?? "Guest",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: userRole == UserRole.teacher
                  ? Colors.blue.shade400
                  : Colors.grey,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              userRole.name.toUpperCase(),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
          teacherInfoCard(teacherUser!)
        ],
      ),
    );
  }

  Widget teacherInfoCard(Teacher teacher){
    return Card();
  }
}
