
import 'package:hikayati/features/stories/data/repositories/story_repo_local_db.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class UploadOrPublishStory {
  final StoryRepoLocalDb _storyRepoLocalDb;
  UploadOrPublishStory(this._storyRepoLocalDb);

  Future<void> uploadStory(Story story) async {
    await _storyRepoLocalDb.addStory(story);
  }

  Future<void> publishStory(Story story) async {
    await _storyRepoLocalDb.publishStory(story.storyId!);
  }

}