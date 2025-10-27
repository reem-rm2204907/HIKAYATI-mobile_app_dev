import 'package:hikayati/core/data/databases/daos/quiz_dao.dart';
import 'package:hikayati/features/quiz/domain/contracts/quiz_repository.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';

class QuizLocalDb implements QuizRepository{
  final QuizDao _quizDao;
  QuizLocalDb(this._quizDao);
  
  @override
  Future<void> addQuestion(StoryQuiz quiz) async{ 
   return await _quizDao.addQuestion(quiz);
  }

  @override
  Future<void> editQuiz(StoryQuiz quiz) async{
    return await _quizDao.editQuiz(quiz);
  }
  
  @override
  Future<void> saveQuiz(StoryQuiz quiz) async{
    return await _quizDao.saveQuiz(quiz);
  } 
  
  @override
  Future<void> uploadQuiz(StoryQuiz quiz) async {
    return await _quizDao.uploadQuiz(quiz);
  }
  
  @override
  Future<List<StoryQuiz>> getQuizes() async{
    return await _quizDao.getQuizes();
  }

}