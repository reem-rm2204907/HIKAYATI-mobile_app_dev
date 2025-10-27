import 'package:floor/floor.dart';

@Entity(
  tableName: "StoryQuiz",
)

class StoryQuiz {
  @PrimaryKey(autoGenerate: true)
  int? quizId;
  String title;
  String storyId;


  StoryQuiz({
  
    this.quizId,
    required this.storyId,
    required this.title });

}