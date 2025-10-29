import 'package:hikayati/features/quiz/domain/entities/answer.dart';

abstract class AnswerRepository {
  Future<void> addAnswer(Answer answer);
  Future<void> updateAnswer(Answer answer);
  Future<List<Answer>> getAnswersForQuestion(int questionId);
  Future<Answer?> getCorrectAnsIndex(int questionId);
}
