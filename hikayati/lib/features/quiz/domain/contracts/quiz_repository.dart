import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';

abstract class QuizRepository {
  Future<void> saveQuiz(StoryQuiz quiz);
  Future<void> uploadQuiz(StoryQuiz quiz);
  Future<void> editQuiz(StoryQuiz quiz);
  Future<List<StoryQuiz>> getQuizes();
  Future<StoryQuiz?> getQuizById(int quizId);
}
