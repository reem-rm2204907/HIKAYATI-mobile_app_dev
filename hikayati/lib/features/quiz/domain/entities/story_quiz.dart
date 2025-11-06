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
  final int numberOfQuestions; // optional
  
  StoryQuiz({
    this.quizId,
    required this.storyId,
    required this.title, 
    this.numberOfQuestions = 1,
    });

  factory StoryQuiz.fromJson(Map<String, dynamic> json) {
    return StoryQuiz(
      quizId: json['quizId'] as int?,
      title: json['title'] as String,
      storyId: json['storyId'] as int,
      numberOfQuestions: json['numberOfQuestions'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'quizId': quizId,
      'title': title,
      'storyId': storyId,
      'numberOfQuestions': numberOfQuestions,
    };
  }
}