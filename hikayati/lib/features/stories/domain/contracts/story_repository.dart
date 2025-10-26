import 'package:hikayati/features/stories/domain/entities/story.dart';

abstract class StoryRepository {
  Future<Story> getStoryById(int id);
  Future<List<Story>> searchStories(
    String query,
    String language,
    String level,
  );
  Future<void> saveStory(Story story);
  Future<void> editStory(Story story);
  Future<void> deleteStory(Story story);
  Future<void> addStory(Story story);
  Future<List<Story>> getAllStories();

  /// Get story by level
  Future<List<Story>> getStoriesByLevel(String level);

  /// Get only published Stories
  Future<List<Story>> getPublishedStories();

  /// Get items by author ID
  Future<List<Story>> getStoriesByAuthor(String authorId);
}
