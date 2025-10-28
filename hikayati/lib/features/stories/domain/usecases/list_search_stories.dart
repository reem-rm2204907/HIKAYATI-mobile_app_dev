import 'package:hikayati/features/stories/domain/contracts/story_repository.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class ListSearchStories {
  final StoryRepository storyRepository;
  ListSearchStories(this.storyRepository);

  Future<List<Story>> call({
    String? title,
    String? language,
    String? level,
    bool? published,
  }) async {
    var stories= await storyRepository.getStories();

    //filter stories by title
    if (title != null) return storyRepository.getStoriesByTitle(title);

    if (language != null) return storyRepository.getStoriesByLanguage(language);
    if (level != null) return storyRepository.getStoriesByLevel(level);
    if (published != null) return storyRepository.getPublishedStories();
  return stories;
  }
}
