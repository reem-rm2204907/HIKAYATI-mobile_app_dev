import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';

@Entity(
  tableName: 'questions',
  foreignKeys: [
    ForeignKey(
      childColumns: ['quizId'],
      parentColumns: ['quizId'],
      entity: StoryQuiz,
    ),
  ],
)
class Question {
  @PrimaryKey(autoGenerate: true)
  final int? questionId;
  final int quizId;
  final String questionStatement;

  Question({
    this.questionId,
    required this.quizId,
    required this.questionStatement,
  });

   factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      quizId: json['quizId'] as int,
      questionStatement: json['questionStatement'] as String,
      questionId: json['questionId'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'quizId': quizId,
      'questionStatement': questionStatement,
      'questionId': questionId,
    };
  }
}
