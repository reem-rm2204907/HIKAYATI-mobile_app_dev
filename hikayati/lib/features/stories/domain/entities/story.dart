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
  String? imageUrl;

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

  factory Story.fromJson(Map<String, dynamic> json) {
    return Story(
      storyId: json['storyId'] as int?,
      quizId: json['quizId'] as int?,
      teacherId: json['teacherId'] as int,
      title: json['title'] as String,
      language: json['language'] as String,
      level: json['level'] as String,
      keywords: json['keywords'] as String,
      author: json['author'] as String,
      numberOfPages: json['numberOfPages'] as int,
      publishedYear: json['publishedYear'] as int,
      isPublished: json['isPublished'] as bool,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'storyId': storyId,
      'quizId': quizId,
      'teacherId': teacherId,
      'title': title,
      'language': language,
      'level': level,
      'keywords': keywords,
      'author': author,
      'numberOfPages': numberOfPages,
      'publishedYear': publishedYear,
      'isPublished': isPublished,
      'imageUrl': imageUrl,
    };
    }
    
  }

