import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';

@Entity(
  tableName: "Answers",
  foreignKeys: [
    ForeignKey(
      childColumns: ["questionId"],
      parentColumns: ["questionId"],
      entity: Question,
    ),
  ],
)
class Answer {
  @PrimaryKey(autoGenerate: true)
  final int? answerId;
  final int questionId;
  final String answerText;
  final bool isCorrectOption;

  Answer({
    this.answerId,
    required this.questionId,
    required this.answerText,
    required this.isCorrectOption,
  });
}


