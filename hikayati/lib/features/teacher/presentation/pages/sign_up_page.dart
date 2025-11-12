import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';
import 'package:hikayati/features/teacher/presentation/providers/teacher_provider.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  bool _obscureText = true;
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final deptartmentController = TextEditingController();
  final passwordController = TextEditingController();

  InputDecoration fieldDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.brown[200]),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey, width: 3),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.brown, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Teacher sign up",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.brown[200],
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),

          const Text(
            "Sign Up Now ",
            style: TextStyle(
              fontSize: 22,
              color: Colors.brown,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            height: 200,
            child: Image.asset(
              "assets/images/login_image.PNG",
              fit: BoxFit.contain,
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(left: 20, top: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Fill in all the required fields below",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.brown,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: fieldDecoration("Name", Icons.person),
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: emailController,
                  decoration: fieldDecoration("Email", Icons.email),
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: passwordController,
                  obscureText: _obscureText,
                  decoration: fieldDecoration("Password", Icons.lock).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureText
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: deptartmentController,
                  decoration: fieldDecoration("Department", Icons.person),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () async {
                    final String name = nameController.text.trim();
                    final String email = emailController.text.trim();
                    final String password = passwordController.text.trim();
                    final String deptartment = deptartmentController.text.trim();

                    if (name.isEmpty || email.isEmpty || password.length < 8) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Invalid input for one of the fields || some fields empty"),
                        ),
                      );
                      return;
                    }

                    final existing = await ref
                        .read(teacherNotifierProvider.notifier)
                        .getTeacherByEmail(email);
                    if (existing != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Email already registered")),
                      );
                      return;
                    }

                    final newteacher = Teacher(
                      name: name,
                      email: email,
                      department: deptartment,
                      password: password,
                    );

                    await ref.read(teacherNotifierProvider.notifier).addTeacher(newteacher);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Teacher $name added!")),
                    );
                  },
                  child: const Text("Create Account", style: TextStyle(color: Colors.brown)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
