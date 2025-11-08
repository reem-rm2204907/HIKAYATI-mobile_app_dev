import 'package:hikayati/features/quiz/domain/entities/question.dart';

abstract class QuestionRepository {
  Future<List<Question>> getQuestions();
  Future<int> addQuestion(Question question);
  Future<void> editQuestion(Question question);
  Future<void> deleteQuestion(Question question);
  Future<Question?> getQuestionById(int questionId);
  Future<List<Question>> getQuestionsForStory(int storyId);
}
