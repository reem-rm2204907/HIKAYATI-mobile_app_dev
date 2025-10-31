import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

@Entity(
  tableName: "stories",

  foreignKeys: [
    ForeignKey(
      childColumns: ["quizId"],
      parentColumns: ["quizId"],
      entity: StoryQuiz,
    ),
    ForeignKey(
      childColumns: ["teacherId"],
      parentColumns: ["teacherId"],
      entity: Teacher,
    ),
  ],
)
class Story {
  @PrimaryKey(autoGenerate: true)
  int? storyId;
  final String title;
  final String author;
  final String language;
  final String level;
  final String keywords;
  final int numberOfPages;
  final int publishedYear;
  final bool isPublished;
  int? quizId;
  final int teacherId;
  final String imageUrl;

  Story({
    this.storyId,
    this.quizId,
    required this.teacherId,
    required this.imageUrl,
    required this.isPublished,
    required this.numberOfPages,
    required this.publishedYear,
    required this.title,
    required this.author,
    required this.language,
    required this.level,
    required this.keywords,
  });
}
