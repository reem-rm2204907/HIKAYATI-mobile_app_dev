import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';

@dao
abstract class AnswerDao {
  @insert
  Future<void> addAnswer(Answer answer);
  @update
  Future<void> updateAnswer(Answer answer);
  @Query(
    "SELECT * FROM Answers WHERE questionId = :questionId AND isCorrectOption = 1",
  )
  Future<Answer?> getCorrectAnsIndex(int questionId);

  @Query("SELECT * FROM Answers WHERE questionId = :questionId")
  Future<List<Answer>> getAnswersForQuestion(int questionId);
}
