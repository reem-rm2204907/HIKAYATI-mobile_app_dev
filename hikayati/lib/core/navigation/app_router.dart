import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/core/presentation/pages/profile_screen.dart';
import 'package:hikayati/core/presentation/widget/main_scaffold.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/presentation/pages/addOrEdit_quiz.dart';
import 'package:hikayati/features/quiz/presentation/pages/quizes_page.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/presentation/pages/add_story_dialog.dart';
import 'package:hikayati/features/stories/presentation/pages/edit_section.dart';
import 'package:hikayati/features/stories/presentation/pages/story_details.dart';
import 'package:hikayati/features/stories/presentation/pages/student_stories_page.dart';
import 'package:hikayati/features/stories/presentation/pages/teacher_Stories_page.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';
import 'package:hikayati/features/teacher/presentation/pages/edit_teacher_profile.dart';
import 'package:hikayati/features/teacher/presentation/pages/login_page.dart';
import 'package:hikayati/features/teacher/presentation/pages/sign_up_page.dart';

class AppRouter {
  static final storiesPage = (
    path: '/',
    name: 'stories',
    screen: const StudentStoriesPage(),
  );

  static final teacherStoriesPage = (
    path: '/teacherStories',
    name: 'teachertoriesPAge',
    screen: const TeacherStoriesPage(),
  );

  static final studentQuiz = (path: '/learnerQuizPage', name: 'quizForStudent');

  static final teacherLogin = (
    path: '/login',
    name: 'teacherLogin',
    screen: const LoginScreen(),
  );
  static final teacherSignUp = (
    path: '/signUp',
    name: 'teacherSignUp',
    screen: const SignUpScreen(),
  );

  static final addStory = (
    path: '/addStory',
    name: 'addStoryDialog',
    screen: const AddStoryDialog(),
  );
  static final editStory = (path: '/editStory', name: '/editStoryDialog');

  static final editSection = (path: '/editSection', name: 'editSectionPage');

  static final router = GoRouter(
    initialLocation: storiesPage.path,
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          final path = state.uri.path;
          int index = 0;
          if (path.contains("/profileScreenPage")) {
            index = 1;
          }
          String title = "";
          if (path == AppRouter.storiesPage.path) {
            title = "Stories Dashboard";
          } else if (path == AppRouter.teacherStoriesPage.path) {
            title = "Stories Dashboard";
          } else {
            title = "Profile";
          }
          return MainScaffold(currentIndex: index, title: title, child: child);
        },
        routes: [
          GoRoute(
            path: storiesPage.path,
            name: storiesPage.name,
            builder: (context, state) => storiesPage.screen,
          ),

          GoRoute(
            path: teacherStoriesPage.path,
            name: teacherStoriesPage.name,
            builder: (context, state) => teacherStoriesPage.screen,
          ),
          GoRoute(
            path: "/profileScreenPage",
            name: "Profile",
            builder: (context, state) => ProfileScreen(),
          ),
        ],
      ),

      GoRoute(
        path: teacherLogin.path,
        name: teacherLogin.name,
        builder: (context, state) => teacherLogin.screen,
      ),
      GoRoute(
        path: teacherSignUp.path,
        name: teacherSignUp.name,
        builder: (context, state) => teacherSignUp.screen,
      ),

      GoRoute(
      path: '/AddorEditQuiz',
      name: 'AddorEditQuiz',
      builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>? ?? {};

      final story   = extra['story'] as Story?;
      final storyId = extra['storyId'] as int?;
      final q = extra['q'] as Question?;
      final ans= extra['ans'] as Answer?;

      return AddorEditQuiz(
        story: story,
        storyId: storyId,
        q: q,
        ans: ans,
        
          );
        },
      ),

    GoRoute(
    path: '/QuizesPage',
    name: 'QuizesPage',
    builder: (context, state) {
    final extra = state.extra as Map<String, dynamic>? ?? {};

    return QuizesPage(
      story: extra['story'] as Story,
      storyId: extra['storyId'] as int,
      storyTitle: extra['title'] as String,
      role: extra['role'] as UserRole,
        );
      },
    ),


      // GoRoute(
      //   path: '/quizesByTeacher',
      //   name: 'quizesByTeacher',
      //   builder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? const {};
      
      //     final storyId = extra['storyId'] as int;
      //     final title = extra['title'] as String;
      //     final story=extra['story'] as Story;
      //     final role = extra['role'] as UserRole;

      //     return Quizesbyteacher(
      //       role: role,
      //       storyId: storyId,
      //       storyTitle: title,
      //       story: story,
      //     );
      //   },
      // ),

    //   GoRoute(
    //   path: '/EditQuestion',
    //   name: 'EditQuestion',
    //   builder: (context, state) {
    //   final extra = state.extra as Map<String, dynamic>? ?? {};

    //   final story   = extra['story'] as Story?;
    //   final storyId = extra['storyId'] as int?;
    //   final q = extra['q'] as Question?;
    //   final ans= extra['ans'] as Answer?;

    //     return EditQuestion(
    //       story: story,
    //       storyId: storyId,
    //       q: q,
    //       ans: ans,
    //     );
    //   },
    // ),

      // GoRoute(
      //   path: '/studentsQuizPage',
      //   name: 'studentsQuizPage',
      //   builder: (context, state) {
      //     final extra = state.extra as Map<String, dynamic>? ?? const {};

      //     final storyId = extra['storyId'] as int;
      //     final title = extra['title'] as String;
      //     final story = extra['story'] as Story;

      //     return StudentsQuizPage(
      //       storyId: storyId,
      //       storyTitle: title,
      //       story: story,
      //     );
      //   },
      // ),

      GoRoute(
        name: addStory.name,
        path: addStory.path,
        pageBuilder: (context, state) {
          return MaterialPage(fullscreenDialog: true, child: addStory.screen);
        },
      ),
      
      GoRoute(
        name: editStory.name,
        path: editStory.path,
        pageBuilder: (context, state) {
          final story = state.extra as Story;
          return MaterialPage(
            fullscreenDialog: true,
            child: AddStoryDialog(story: story),
          );
        },
      ),

      GoRoute(
        path: '/storyDetailsPage',
        name: 'storyDetail',

        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final story = extra['story'] as Story;
          final role = extra['role'] as UserRole;
          return StoryDetails(story: story, role: role);
        },
      ),
      GoRoute(
        path: '/editTeacherProfile',
        name: 'Teacher Profile',
        builder: (context, state) {
          final teacher = state.extra as Teacher;
          return EditTeacherProfileScreen(teacher: teacher);
        },
      ),

      GoRoute(
        path: editSection.path,
        builder: (context, state) {
          final story = state.extra as Story;
          return EditStorySectionsPage(story: story);
        },
      ),
    ],
  );
}
