import 'package:hikayati/core/data/databases/daos/question_dao.dart';
import 'package:hikayati/core/data/databases/daos/answer_dao.dart';
import 'package:hikayati/features/quiz/domain/contracts/quiz_repository.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';

class QuizRepoLocalDb implements QuizRepository {
  final QuestionDao questionDao;
  final AnswerDao answerDao;

  QuizRepoLocalDb({required this.questionDao, required this.answerDao});

  @override
  Future<List<Question>> getQuestionsForStory(int storyId) async{
    return await questionDao.getQuestionsForStory(storyId);
  }

  @override
  Future<int> addQuestion(Question question) async {
    return await questionDao.addQuestion(question);
  }

  @override
  Future<void> editQuestion(Question question) {
    return questionDao.editQuestion(question);
  }

  @override
  Future<void> deleteQuestion(Question question) async {
    return await questionDao.deleteQuestion(question);
  }

  @override
  Future<List<Answer>> getAnswersForQuestion(int questionId) async {
    return await answerDao.getAnswersForQuestion(questionId);
  }

  @override
  Future<void> addAnswer(Answer answer) async {
    return await answerDao.addAnswer(answer);
  }

  @override
  Future<void> updateAnswer(Answer answer) async {
    return await answerDao.updateAnswer(answer);
  }

  @override
  Future<Answer?> getCorrectAnswer(int questionId) async {
    return await answerDao.getCorrectAnsIndex(questionId);
  }

  @override
  Future<Question?> getQuestionById(int questionId) async {
    return await questionDao.getQuestionById(questionId);
  }

  @override
  Future<List<Question>> getQuestions() async {
    return await questionDao.getQuestions();
  }
}
