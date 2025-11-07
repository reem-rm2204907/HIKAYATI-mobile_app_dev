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
  Future<void> editStory(Story story);

  @Query("SELECT * FROM stories WHERE isPublished=1")
  Future<List<Story>> getPublishedStories();


  @Query("UPDATE stories SET isPublished=1 WHERE storyId=:id")
  Future<void> publishStory(int id);

}
