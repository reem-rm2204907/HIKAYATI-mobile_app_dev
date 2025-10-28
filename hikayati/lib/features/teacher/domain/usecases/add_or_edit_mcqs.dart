import 'package:hikayati/features/quiz/data/repositories/quiz_local_db.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';

class AddOrEditMcqs {
  QuizLocalDb _quizLocalDb;
  AddOrEditMcqs(this._quizLocalDb);

  Future<void> addMcq(StoryQuiz quiz) async {
    await _quizLocalDb.addQuestion(quiz);
  }

  Future<void> editMcq(StoryQuiz quiz) async {
    await _quizLocalDb.editQuiz(quiz);
  }
}