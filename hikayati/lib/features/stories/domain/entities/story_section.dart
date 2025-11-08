import 'package:floor/floor.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

@Entity(
  tableName: 'storySections',
  foreignKeys: [
    ForeignKey(
      childColumns: ['storyId'],
      parentColumns: ['storyId'],
      entity: Story,
      onDelete: ForeignKeyAction.cascade, 
      onUpdate: ForeignKeyAction.cascade,
    ),
  ],
)
class StorySection {
  @PrimaryKey(autoGenerate: true)
  final int? sectionId;

  final int storyId;
  final String? imageUrl;
  final String text;

  StorySection({
    this.sectionId,
    required this.storyId,
    this.imageUrl,
    required this.text,
  });

  factory StorySection.fromJson(Map<String, dynamic> json) {
    return StorySection(
      sectionId: json['sectionId'] as int?,
      imageUrl: json['imageUrl'] as String?,
      storyId: json['storyId'] as int,
      text: json['text'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'storyId': storyId,
      'imageUrl': imageUrl,
      'text': text,
      'sectionId': sectionId,
    };
    }
}
