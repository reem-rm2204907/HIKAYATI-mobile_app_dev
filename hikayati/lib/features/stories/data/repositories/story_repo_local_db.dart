import 'package:hikayati/core/data/databases/daos/story_dao.dart';
import 'package:hikayati/features/stories/domain/contracts/story_repository.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class StoryRepoLocalDb implements StoryRepository {
  final StoryDao _storyDao;

  StoryRepoLocalDb(this._storyDao);

  @override
  Future<void> addStory(Story story) => _storyDao.addStory(story);

  @override
  Future<void> deleteStory(Story story) => _storyDao.deleteStory(story);

  @override
  Future<void> editStory(Story story) => _storyDao.editStory(story);

  @override
  Future<List<Story>> getPublishedStories() => _storyDao.getPublishedStories();

  @override
  Stream<List<Story>> getStories() => _storyDao.getStories();

  @override
  Future<List<Story>> getStoriesByLanguage(String language) =>
      _storyDao.getStoriesByLanguage(language);

  @override
  Future<List<Story>> getStoriesByLevel(String level) =>
      _storyDao.getStoriesByLevel(level);

  @override
  Future<Story?> getStoryById(int id) => _storyDao.getStoryById(id);

  @override
  Future<void> saveStory(Story story) => _storyDao.saveStory(story);

  @override
  Future<List<Story>> getStoriesByTitle(String title) =>
      _storyDao.getStoriesByTitle(title);
}
