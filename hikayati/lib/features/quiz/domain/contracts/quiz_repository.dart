
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';

abstract class QuizRepository {

//Future<void>addQuestion(StoryQuiz quiz); // add a quiz with its options
//Future<int?>getCorrectAnsIndex(int quizId);
//Future<void>editQuestion(StoryQuiz quiz);
Future<void>saveQuiz(StoryQuiz quiz);
Future<void>uploadQuiz(StoryQuiz quiz);
Future<List<StoryQuiz>> getQuizes();
Future<StoryQuiz?> getQuizById(int quizId);

}