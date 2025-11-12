import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/navigation/app_router.dart';
import 'package:hikayati/features/teacher/presentation/providers/current_logged_in_teacher_provider.dart';

class MainScaffold extends ConsumerWidget {
  final Widget child;
  final int currentIndex;
  final String title;
  const MainScaffold({
    super.key,
    required this.child,
    required this.title,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teacherstate = ref.watch(currentLoggedTeacherProvider);
    final isWide = MediaQuery.of(context).size.width > 600;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.brown[200],
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (teacherstate != null)
            IconButton(
              icon: Icon(Icons.logout, color: Colors.red),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(
                      "Logout",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    content: Text(
                      "Are you sure you want to logout?",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(
                          "Cancel",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.red,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          ref
                                  .read(currentLoggedTeacherProvider.notifier)
                                  .state =
                              null;
                          Navigator.of(context).pop();
                          context.go(AppRouter.storiesPage.path);
                        },
                        child: Text("Logout"),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      drawer: isWide
          ? null
          : Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(color:Colors.brown[200]),
                    child: const Center(
                      child: Text(
                        'Hikayati Menu',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  ListTile(
                    leading: Icon(Icons.home, color:Colors.brown[200]),
                    title: const Text(
                      'Home',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    onTap: () {
                      context.pop();
                      final teacher = ref.read(currentLoggedTeacherProvider);
                      if (teacher != null) {
                        context.go(AppRouter.teacherStoriesPage.path);
                      } else {
                        context.go(AppRouter.storiesPage.path);
                      }
                    },
                  ),
                  if (teacherstate == null)
                    ListTile(
                      leading: Icon(Icons.lock, color: Colors.brown[200]),
                      title: const Text(
                        'Teacher Login',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onTap: () {
                        context.pop();
                        context.push(AppRouter.teacherLogin.path);
                      },
                    ),
                  ListTile(
                    leading: Icon(Icons.language, color: Colors.brown[200]),
                    title: const Text(
                      'Change Language',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Language changed successfully'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                      context.pop();
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.person, color: Colors.brown[200]),
                    title: const Text(
                      'Profile',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    onTap: () {
                      context.pop();
                      context.push("/profileScreenPage");
                    },
                  ),
                ],
              ),
            ),
      body: Row(
        children: [
          if (isWide)
            NavigationRail(
              selectedIndex: currentIndex,
              onDestinationSelected: (index) {
                if (index == 0) {
                  final teacher = ref.read(currentLoggedTeacherProvider);
                  if (teacher != null) {
                    context.go(AppRouter.teacherStoriesPage.path);
                  } else {
                    context.go(AppRouter.storiesPage.path);
                  }
                } else {
                  context.go("/profileScreenPage");
                }
              },
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.home),
                  label: Text("Home"),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.person),
                  label: Text("Profile"),
                ),
              ],
            ),

          Expanded(child: child),
        ],
      ),

      bottomNavigationBar: isWide
          ? null
          : BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (index) {
                if (index == 0) {
                  //logged teacher
                  final teacher = ref.read(currentLoggedTeacherProvider);
                  if (teacher != null) {
                    context.go(AppRouter.teacherStoriesPage.path);
                  } else {
                    context.go(AppRouter.storiesPage.path);
                  }
                } else {
                  context.go("/profileScreenPage");
                }
              },
              selectedItemColor: Colors.black,
              unselectedItemColor: Colors.brown[200],
              items: [
                BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.brown[200],), label: "Home"),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person, color: Colors.brown[200]),
                  label: "Profile",
                ),
              ],
            ),
    );
  }
}
