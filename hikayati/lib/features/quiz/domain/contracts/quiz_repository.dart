import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';

abstract class QuizRepository {
  Future<List<Question>> getQuestions();
  Future<int> addQuestion(Question question);
  Future<void> editQuestion(Question question);
  Future<void> deleteQuestion(Question question);
  Future<Question?> getQuestionById(int questionId);
  Future<List<Question>> getQuestionsForStory(int storyId);

  Future<void> addAnswer(Answer answer);
  Future<void> updateAnswer(Answer answer);
  Future<List<Answer>> getAnswersForQuestion(int questionId);
  Future<Answer?> getCorrectAnswer(int questionId);
  Future<void> updateQuestionWithAnswers(Question question, List<Answer> newAnswers);
}
