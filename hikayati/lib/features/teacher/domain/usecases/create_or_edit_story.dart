import 'package:hikayati/features/stories/data/repositories/story_repo_local_db.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class CreateOrEditStory {
  final StoryRepoLocalDb _storyRepoLocalDb;
  CreateOrEditStory(this._storyRepoLocalDb);

  Future<void> createStory(Story story) async{
    await _storyRepoLocalDb.addStory(story);
  }

  Future<void> editStory(Story story) async {
    await _storyRepoLocalDb.editStory(story);
  }

}