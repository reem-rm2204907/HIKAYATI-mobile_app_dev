import 'package:hikayati/features/stories/domain/entities/story.dart';

abstract class StoryRepository {
  Future<Story> getStory(int id);
  Future<List<Story>> searchStories(
    String query,
    String language,
    String level,
  );
  Future<void> saveStory(Story story);
  Future<List<Story>> getAllStories();

  /// Search story by query
  /// Searches title, authors, description
  Future<List<Story>> searchItems(String query);

  /// Get story by level
  Future<List<Story>> getItemsByLevel(String level);

  /// Get only published Stories
  Future<List<Story>> getPublishedStories();

  /// Get items by author ID
  Future<List<Story>> getStoryByAuthor(String authorId);
}
