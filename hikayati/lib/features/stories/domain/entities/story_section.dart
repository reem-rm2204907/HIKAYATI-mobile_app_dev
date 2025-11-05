import 'package:floor/floor.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

@Entity(
  tableName: 'storySections',
  foreignKeys: [
    ForeignKey(
      childColumns: ['storyId'],
      parentColumns: ['storyId'],
      entity: Story,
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
}
