import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

@Entity(
  tableName: "stories",
<<<<<<< HEAD
  foreignKeys: [
    ForeignKey(
      childColumns: ["quizId"],
      parentColumns: ["quizId"],
      entity: StoryQuiz,
    ),
    ForeignKey(
      childColumns: ["author"],
      parentColumns: ["name"],
      entity: Teacher,
    ),
  ],
=======
>>>>>>> 8324eb941bed86c3bb3195b900869118f11c76b8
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
  final int? quizID;

  Story({
    this.storyId,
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
