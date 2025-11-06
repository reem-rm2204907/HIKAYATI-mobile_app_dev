import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/navigation/app_router.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';
import 'package:hikayati/features/teacher/presentation/providers/current_logged_in_teacher_provider.dart';
import 'package:hikayati/features/teacher/presentation/providers/teacher_provider.dart';

class EditTeacherProfileScreen extends ConsumerStatefulWidget {
  final Teacher teacher;
  const EditTeacherProfileScreen({super.key, required this.teacher});

  @override
  ConsumerState<EditTeacherProfileScreen> createState() =>
      _EditTeacherProfileScreenState();
}

class _EditTeacherProfileScreenState
    extends ConsumerState<EditTeacherProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _departmentController;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _departmentController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.teacher.name);
    _emailController = TextEditingController(text: widget.teacher.email);
    _departmentController = TextEditingController(
      text: widget.teacher.department,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edit Profile",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _departmentController,
              decoration: InputDecoration(
                labelText: "Department",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () async {
                final name = _nameController.text.trim();
                final email = _emailController.text.trim();
                final department = _departmentController.text.trim();

                if (name.isEmpty || email.isEmpty || department.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("All fields must be filled to be updated."),
                    ),
                  );
                  return;
                }
                if (email != widget.teacher.email) {
                  final existing = await ref
                      .read(teacherNotifierProvider.notifier)
                      .getTeacherByEmail(email);

                  if (existing != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Email already in use.")),
                    );
                    return;
                  }
                }
                final updatedTeacher = widget.teacher.copyWith(
                  name: name,
                  email: email,
                  department: department,
                );
                await ref
                    .read(teacherNotifierProvider.notifier)
                    .updateTeacher(updatedTeacher);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Updated successfully!")),
                );
                ref.read(currentLoggedTeacherProvider.notifier).state =
                    updatedTeacher;

                context.go(AppRouter.storiesPage.path);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Update Changes"),
            ),
          ],
        ),
      ),
    );
  }
}
