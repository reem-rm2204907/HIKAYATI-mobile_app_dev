
import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';

@dao
abstract class QuizDao {
  @insert
  Future<void> addQuestion(StoryQuiz quiz);

  @update
  Future<void> editQuiz(StoryQuiz quiz);

  @update
  Future<void> saveQuiz(StoryQuiz quiz);

  @insert
  Future<void> uploadQuiz(StoryQuiz quiz);

  @Query('SELECT * FROM StoryQuiz')
  Future<List<StoryQuiz>> getQuizes();
}