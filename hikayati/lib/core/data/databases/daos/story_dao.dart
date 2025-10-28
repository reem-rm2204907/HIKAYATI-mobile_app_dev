import 'package:floor/floor.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

@dao
abstract class StoryDao {
  @Query("SELECT * FROM stories")
  Future<List<Story>> getStories();

  @insert
  Future<void> addStory(Story story);

  @delete
  Future<void> deleteStory(Story story);

  @Query("SELECT * FROM stories WHERE storyId =:id")
  Future<Story?> getStoryById(int id);

  @update
  Future<void> saveStory(Story story);

  @update
  Future<void> editStory(Story story);

  @Query("SELECT * FROM stories WHERE level=:level")
  Future<List<Story>> getStoriesByLevel(String level);

  @Query("SELECT * FROM stories WHERE isPublised=1")
  Future<List<Story>> getPublishedStories();

  @Query("SELECT * FROM stories WHERE language=:language")
  Future<List<Story>> getStoriesByLanguage(String language);

  @Query("SELECT * FROM stories WHERE title=:title")
  Future<List<Story>> getStoriesByTitle(String title);

  @Query("UPDATE stories SET isPublished=1 WHERE id=:id")
  Future<void> publishStory(int id);


}
