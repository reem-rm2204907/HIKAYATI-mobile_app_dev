import 'package:floor/floor.dart';
import 'package:hikayati/features/stories/domain/entities/story_section.dart';

@dao
abstract class SectionDao {
  @Query('SELECT * FROM storySections WHERE storyId = :storyId')
  Future<List<StorySection>> getSectionsByStoryId(int storyId);

  @insert
  Future<void> addSection(StorySection section);

  @update
  Future<void> updateSection(StorySection section);

  @delete
  Future<void> deleteSection(StorySection section);
}
