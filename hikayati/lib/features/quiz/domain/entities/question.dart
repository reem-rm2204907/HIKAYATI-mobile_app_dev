import 'package:floor/floor.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

@Entity(
  tableName: 'questions',
  foreignKeys: [
    ForeignKey(
      childColumns: ['storyId'],
      parentColumns: ['storyId'],
      entity: Story,
      onDelete: ForeignKeyAction.cascade, 
      onUpdate: ForeignKeyAction.cascade,
    ),
  ],
)
class Question {
  @PrimaryKey(autoGenerate: true)
  final int? questionId;
  final int storyId;
  final String questionStatement;

  Question({
    this.questionId,
    required this.storyId,
    required this.questionStatement,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      storyId: json['storyId'] as int,
      questionStatement: json['questionStatement'] as String,
      questionId: json['questionId'] as int?,
    );
  }
}
