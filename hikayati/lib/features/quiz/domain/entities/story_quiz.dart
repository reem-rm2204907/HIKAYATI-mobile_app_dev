import 'package:floor/floor.dart';

@Entity(
  tableName: "StoryQuiz",
)

class StoryQuiz {
  @PrimaryKey(autoGenerate: true)
  String quizId;
  String title;
  String storyId;
  final List<Map<String,dynamic>>questions;

  // { 
  // "choices": ["Blue", "Red", "Green"], 
  // "correctIndex": 1 
  // }

  StoryQuiz({
    required this.questions, 
    required this.quizId,
    required this.storyId,
    required this.title });

}