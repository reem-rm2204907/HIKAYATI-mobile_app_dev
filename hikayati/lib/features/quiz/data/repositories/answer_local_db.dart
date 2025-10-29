import 'package:hikayati/core/data/databases/daos/answer_dao.dart';
import 'package:hikayati/features/quiz/domain/contracts/answer_repository.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';

class AnswerLocalDb implements AnswerRepository {
  final AnswerDao _answerDao;
  AnswerLocalDb(this._answerDao);
  @override
  Future<List<Answer>> getAnswersForQuestion(int questionId) async {
    return await _answerDao.getAnswersForQuestion(questionId);
  }

  @override
  Future<Answer?> getCorrectAnsIndex(int questionId) async {
    return await _answerDao.getCorrectAnsIndex(questionId);
  }

  @override
  Future<void> updateAnswer(Answer answer) async {
    return await _answerDao.updateAnswer(answer);
  }

  @override
  Future<void> addAnswer(Answer answer) async {
    return await _answerDao.addAnswer(answer);
  }
}



