import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/core/navigation/app_router.dart';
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
          SizedBox(height: 10),
          if (userRole == UserRole.teacher)
            ElevatedButton.icon(
              onPressed: () {
                context.go('/editTeacherProfile', extra: teacherUser);
              },
              label: const Text("Edit Profile"),
              icon: const Icon(Icons.edit),
            ),
          if (userRole == UserRole.teacher) teacherInfoCard(teacherUser!),
          if (userRole == UserRole.teacher)
            TextButton.icon(
              onPressed: () {
                ref.read(currentLoggedTeacherProvider.notifier).state=null;
                context.go(AppRouter.storiesPage.path);
              },
              icon: Icon(Icons.logout, color: Colors.red),
              label: const Text("Logout", style: TextStyle(color: Colors.red)),
            ),
          if (userRole == UserRole.student)
            Card(
              elevation: 3,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 12, left: 12),
                    child: Center(
                      child: Text(
                        "Welcome Guest",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Divider(height: 1, thickness: 1),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Center(
                      child: Center(
                        child: Text(
                          "Start your learning journey!",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: Center(
                      child: Image.asset(
                        "assets/images/guest_profile.PNG",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget teacherInfoCard(Teacher teacher) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12, left: 12),
            child: Text(
              "Personal Information",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Divider(height: 1, thickness: 1),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 140,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "ID",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("${teacher.teacherId}"),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 140,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Name",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(teacher.name),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 140,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Email",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(teacher.email),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 140,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Department",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(teacher.department),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
