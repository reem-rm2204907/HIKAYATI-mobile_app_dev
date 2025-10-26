import 'package:floor/floor.dart';

@Entity(tableName: "stories", )
class Story {
  final String title;
  final String author; //list of teachers
  final String language;
  final String level;
  final String keywords;
  final int numberOfPages;
  final int publishedYear;
  final bool isPublished;

  Story({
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
