import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

@Entity(tableName: 'learners')
class Learner { // User superclass?
  @PrimaryKey(autoGenerate: true)
  int? id;
  String name;
  String email;
  String password; // hash ?
  Map<StoryQuiz,double>? quizGrades;
  List<Story>? downloadedStories;

  Learner({
    required this.name,
    required this.email,
    required this.password,
  });
}