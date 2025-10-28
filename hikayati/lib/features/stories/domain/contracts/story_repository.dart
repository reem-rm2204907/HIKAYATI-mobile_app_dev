import 'package:hikayati/features/stories/domain/entities/story.dart';

abstract class StoryRepository {
  Future<Story?> getStoryById(int id);
  Future<void> saveStory(Story story);
  Future<void> editStory(Story story);
  Future<void> deleteStory(Story story);
  Future<void> addStory(Story story);
  Future<void> publishStory(int id);
  Future<List<Story>> getStories();
  Future<List<Story>> getStoriesByLevel(String level);
  Future<List<Story>> getStoriesByTitle(String title);
  Future<List<Story>> getPublishedStories();
  Future<List<Story>> getStoriesByLanguage(String language);


}
