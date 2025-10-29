
import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';

@dao
abstract class QuizDao {

  @update
  Future<void> saveQuiz(StoryQuiz quiz);

  @insert
  Future<void> uploadQuiz(StoryQuiz quiz);

  @Query('SELECT * FROM StoryQuiz')
  Future<List<StoryQuiz>> getQuizes();
  
  @Query('SELECT * FROM StoryQuiz WHERE quizId = :quizId')
  Future<int?> getCorrectAnsIndex(int quizId);
  
}