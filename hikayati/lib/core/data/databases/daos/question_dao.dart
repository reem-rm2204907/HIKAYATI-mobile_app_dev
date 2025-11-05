
import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';

@dao
abstract class QuestionDao {

@Query("SELECT * FROM questions")
Future<List<Question>> getQuestions();

@insert
Future<void> addQuestion(Question question);

@update
Future<void>editQuestion(Question question);

@delete
Future<void> deleteQuestion(Question question);

@Query("SELECT * FROM questions WHERE questionId=:questionId")
Future<Question?> getQuestionById(int questionId);

@Query("SELECT * FROM questions WHERE quizId=:quizId")
Future<List<Question>> getQuestionsForQuiz(int quizId);
}