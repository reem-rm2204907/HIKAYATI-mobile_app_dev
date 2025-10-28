import 'package:floor/floor.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

@Entity(
  tableName: "StoryQuiz",
  foreignKeys: [
    ForeignKey(
      childColumns: ['storyId'], 
      parentColumns: ['storyId'], 
      entity: Story
      )
  ]
)

class StoryQuiz {
  @PrimaryKey(autoGenerate: true)
  final int? quizId;
  final String title;
  final int storyId;
  final String optionA;
  final String optionB;
  final String optionC;
  final int correctAnsIndex;



  StoryQuiz({
    this.quizId,
    required this.storyId,
    required this.title, 
    required this.optionA,
    required this.optionB,
    required this.optionC,
    required this.correctAnsIndex,
    });

}