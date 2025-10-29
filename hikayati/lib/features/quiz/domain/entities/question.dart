
import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';

@Entity(tableName: 'questions',
foreignKeys: [
  ForeignKey(childColumns: ['quizId'], parentColumns: ['quizId'], entity: StoryQuiz)
]
)

class Question {
  @PrimaryKey(autoGenerate: true)
  int? questionId;
  int quizId;
  final String questionStatement;
  final String optionA;
  final String optionB;
  final String optionC;
  final int correctAnsIndex;
  final int selectedAnsIndex;
  
  Question({
    required this.optionA,
    required this.optionB,
    required this.optionC,
    required this.correctAnsIndex,
    required this.quizId,
    required this.questionStatement,
    required this.selectedAnsIndex,
  });

}