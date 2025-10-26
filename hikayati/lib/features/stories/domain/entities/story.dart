import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

@Entity(
  tableName: "stories",
  foreignKeys: [
    ForeignKey(
      childColumns: ["quizId"],
      parentColumns: ["storyId"],
      entity: StoryQuiz,
    ),
    ForeignKey(
      childColumns: ["id"],
      parentColumns: ["storyId"],
      entity: Teacher,
    ),
  ],
)
class Story {
  @PrimaryKey(autoGenerate: true)
  final int? storyId;
  final String title;
  final String author; //list of teachers
  final String language;
  final String level;
  final String keywords;
  final int numberOfPages;
  final int publishedYear;
  final bool isPublished;

  Story({
    required this.storyId,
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
