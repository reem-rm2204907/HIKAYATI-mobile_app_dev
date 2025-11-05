import 'package:hikayati/features/stories/domain/entities/story_section.dart';

abstract class SectionRepository {
  Future<List<StorySection>> getSections(int storyId);
  Future<void> addSection(StorySection section);
  Future<void> updateSection(StorySection section);
  Future<void> deleteSection(StorySection section);
}
