import 'package:floor/floor.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

@Entity(
  tableName: "stories",

  foreignKeys: [
    ForeignKey(
      childColumns: ["teacherId"],
      parentColumns: ["teacherId"],
      entity: Teacher,
      onDelete: ForeignKeyAction.cascade, 
      onUpdate: ForeignKeyAction.cascade,
    ),
    ForeignKey(
      childColumns: ["questionId"],
      parentColumns: ["questionId"],
      entity: Question,
    ),
  ],
)
class Story {
  @PrimaryKey(autoGenerate: true)
  int? storyId;
  final int? questionId;
  final String title;
  final String author;
  final String language;
  final String level;
  final String keywords;
  final int numberOfPages;
  final int publishedYear;
  final bool isPublished;
  final int teacherId;
  String? imageUrl;
  String? audioUrl;

  Story({
    this.storyId,
    this.questionId,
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
    this.audioUrl,
  });

  factory Story.fromJson(Map<String, dynamic> json) {
    return Story(
      storyId: json['storyId'] as int?,
      questionId: json["questionId"] as int?,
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
      audioUrl: json['audioUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'storyId': storyId,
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
      'audioUrl' : audioUrl,
    };
  }

  Story copyWith({
    required int storyId,
    int? questionId,
    int? teacherId,
    String? title,
    String? author,
    String? language,
    String? level,
    String? keywords,
    int? numberOfPages,
    int? publishedYear,
    bool? isPublished,
    String? imageUrl,
  }) {
    return Story(
      storyId: storyId,
      questionId: questionId ?? this.questionId,
      teacherId: teacherId ?? this.teacherId,
      title: title ?? this.title,
      author: author ?? this.author,
      language: language ?? this.language,
      level: level ?? this.level,
      keywords: keywords ?? this.keywords,
      numberOfPages: numberOfPages ?? this.numberOfPages,
      publishedYear: publishedYear ?? this.publishedYear,
      isPublished: isPublished ?? this.isPublished,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
