import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';

@Entity(
  tableName: "Answers",
  foreignKeys: [
    ForeignKey(
      childColumns: ["questionId"],
      parentColumns: ["questionId"],
      entity: Question,
      onDelete: ForeignKeyAction.cascade, 
      onUpdate: ForeignKeyAction.cascade,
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

  factory Answer.fromJson(Map<String, dynamic> json) {
    return Answer(
      answerId: json['answerId'] as int?,
      questionId: json['questionId'] as int,
      answerText: json['answerText'] as String,
      isCorrectOption: json['isCorrectOption'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'answerId': answerId,
      'questionId': questionId,
      'answerText': answerText,
      'isCorrectOption': isCorrectOption,
    };
  }
}


