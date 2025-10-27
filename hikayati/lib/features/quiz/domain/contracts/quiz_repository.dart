
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';

abstract class QuizRepository {

Future<void>addQuestion(StoryQuiz quiz);
Future<void>editQuiz(StoryQuiz quiz);
Future<void>saveQuiz(StoryQuiz quiz);
Future<void>uploadQuiz(StoryQuiz quiz);
Future<List<StoryQuiz>> getQuizes();

}