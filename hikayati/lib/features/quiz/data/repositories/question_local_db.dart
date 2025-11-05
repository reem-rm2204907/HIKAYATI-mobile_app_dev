
import 'package:hikayati/core/data/databases/daos/question_dao.dart';
import 'package:hikayati/features/quiz/domain/contracts/question_repository.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';

class QuestionLocalDb implements QuestionRepository {
  final QuestionDao _questionDao;
  QuestionLocalDb(this._questionDao);

  @override
  Future<void> addQuestion(Question question) async {
    return await _questionDao.addQuestion(question);
  }

  @override
  Future<void> deleteQuestion(Question question) async {
   return await _questionDao.deleteQuestion(question);
  }

  @override
  Future<void> editQuestion(Question question) async {
    return await _questionDao.editQuestion(question);
  }

  @override
  Future<List<Question>> getQuestions() async {
   return await _questionDao.getQuestions();
  }
  
  @override
  Future<Question?> getQuestionById(int questionId) async {
    return await _questionDao.getQuestionById(questionId);
  }
  
  @override
  Future<List<Question>> getQuestionsForQuiz(int quizId) async {
    return await _questionDao.getQuestionsForQuiz(quizId);
  }
}