import 'package:flutter/cupertino.dart';
import 'package:hikayati/core/data/databases/daos/section_dao.dart';
import 'package:hikayati/core/data/databases/daos/story_dao.dart';
import 'package:hikayati/features/stories/domain/contracts/story_repository.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/domain/entities/story_section.dart';

class StoryRepoLocalDb implements StoryRepository {
  final StoryDao _storyDao;

  StoryRepoLocalDb(this._storyDao);

  @override
  Future<void> addStory(Story story) async {
    return await _storyDao.addStory(story);
  }

  @override
  Future<void> deleteStory(Story story) async {
    return await _storyDao.deleteStory(story);
  }

  @override
  Future<void> editStory(Story story) async {
    return await _storyDao.editStory(story);
  }

  @override
  Future<List<Story>> getPublishedStories() async {
    return await _storyDao.getPublishedStories();
  }

  @override
  Future<List<Story>> getStories() async {
    return await _storyDao.getStories();
  }

  @override
  Future<List<Story>> getStoriesByLanguage(String language) async {
    return await _storyDao.getStoriesByLanguage(language);
  }

  @override
  Future<List<Story>> getStoriesByLevel(String level) async {
    return await _storyDao.getStoriesByLevel(level);
  }

  @override
  Future<List<Story>> getStoriesByTitle(String title) async {
    return await _storyDao.getStoriesByTitle(title);
  }

  @override
  Future<void> publishStory(int id) async {
    return await _storyDao.publishStory(id);
  }
  
  @override
  Future<Story?> getStoryById(int id) async {
    return await _storyDao.getStoryById(id);
  }

}
