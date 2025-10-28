import 'package:hikayati/features/quiz/data/repositories/quiz_local_db.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';

class AddOrEditMcqs {
  QuizLocalDb _quizLocalDb;
  StoryQuiz quiz;
  AddOrEditMcqs(this._quizLocalDb, this.quiz);

  Future<void> addMcq() async {
    _quizLocalDb.addQuestion(quiz);
    
  }
}