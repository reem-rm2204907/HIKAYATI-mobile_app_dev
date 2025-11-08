
import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';

@dao
abstract class QuestionDao {

@Query("SELECT * FROM questions")
Future<List<Question>> getQuestions();

@ Insert()
Future<int> addQuestion(Question question);

@update
Future<void>editQuestion(Question question);

@delete
Future<void> deleteQuestion(Question question);

@Query("SELECT * FROM questions WHERE questionId=:questionId")
Future<Question?> getQuestionById(int questionId);

@Query("SELECT * FROM questions WHERE storyId=:storyId")
Future<List<Question>> getQuestionsForStory(int storyId);

}