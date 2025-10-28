import 'package:floor/floor.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

@Entity(
  tableName: "StoryQuiz",
  foreignKeys: [
    ForeignKey(childColumns: ['storyId'], parentColumns: ['storyId'], entity: Story)
  ]
)

class StoryQuiz {
  @PrimaryKey(autoGenerate: true)
  int? quizId;
  String title;
  int storyId;
  // list of MCQs

  StoryQuiz({
  
    this.quizId,
    required this.storyId,
    required this.title });

}