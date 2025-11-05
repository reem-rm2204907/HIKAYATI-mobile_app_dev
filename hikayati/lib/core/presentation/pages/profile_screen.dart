import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/features/teacher/presentation/providers/current_logged_in_teacher_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teacherUser = ref.watch(currentLoggedTeacherProvider);
    final userRole = teacherUser != null ? UserRole.teacher : UserRole.student;
   return Padding(padding: const EdgeInsets.all(13), child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
    SizedBox(height: 15,),
    CircleAvatar(radius: 45, backgroundColor: Colors.blue.shade300,child: const Icon(Icons.person, size: 60,color: Colors.white,),)
   ],),);
}
}