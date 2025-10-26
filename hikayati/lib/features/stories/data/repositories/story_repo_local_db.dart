import 'package:hikayati/features/stories/domain/contracts/story_repository.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class StoryRepoLocalDb implements StoryRepository{
  @override
  Future<void> addStory(Story story) {
    // TODO: implement addStory
    throw UnimplementedError();
  }

  @override
  Future<void> deleteStory(Story story) {
    // TODO: implement deleteStory
    throw UnimplementedError();
  }

  @override
  Future<void> editStory(Story story) {
    // TODO: implement editStory
    throw UnimplementedError();
  }

  @override
  Future<List<Story>> getAllStories() {
    // TODO: implement getAllStories
    throw UnimplementedError();
  }

  @override
  Future<List<Story>> getPublishedStories() {
    // TODO: implement getPublishedStories
    throw UnimplementedError();
  }

  @override
  Future<List<Story>> getStoriesByAuthor(String authorId) {
    // TODO: implement getStoriesByAuthor
    throw UnimplementedError();
  }

  @override
  Future<List<Story>> getStoriesByLevel(String level) {
    // TODO: implement getStoriesByLevel
    throw UnimplementedError();
  }

  @override
  Future<Story> getStoryById(int id) {
    // TODO: implement getStoryById
    throw UnimplementedError();
  }

  @override
  Future<void> saveStory(Story story) {
    // TODO: implement saveStory
    throw UnimplementedError();
  }

  @override
  Future<List<Story>> searchStories(String query, String language, String level) {
    // TODO: implement searchStories
    throw UnimplementedError();
  }



 

}