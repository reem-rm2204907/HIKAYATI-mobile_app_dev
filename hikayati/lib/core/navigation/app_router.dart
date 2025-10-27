
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/features/quiz/presentation/pages/quiz_page.dart';
import 'package:hikayati/features/stories/presentation/pages/student_stories_page.dart';

class AppRouter {
  static final storiesPage = (
    path: '/',
    name: 'stories',
    screen: const StudentStoriesPage(),
  );

  static final studentQuiz = (
    path: '/learnerQuizPage',
    name: 'quizForStudent',
    screen: const QuizPage(role: UserRole.student),
  );

  static final teacherQuiz = (
    path: '/techearQuizPage',
    name: 'createQuiz',
    screen: const QuizPage(role: UserRole.teacher), 
  );
  
  static final router = GoRouter(
    initialLocation: storiesPage.path,
    routes: [
        GoRoute(
        path: storiesPage.path,
        name: storiesPage.name,
        builder: (context, state) => storiesPage.screen,
      ),
      GoRoute(
        path: studentQuiz.path,
        name: studentQuiz.name,
        builder: (context, state) => studentQuiz.screen,
      ),
      GoRoute(
        path: teacherQuiz.path,
        name: teacherQuiz.name,
        builder: (context, state) => teacherQuiz.screen,
      ),
    ],
  );
}
