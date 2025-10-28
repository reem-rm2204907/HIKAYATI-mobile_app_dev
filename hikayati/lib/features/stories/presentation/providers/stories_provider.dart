import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/data/databases/database_provider.dart';
import 'package:hikayati/features/stories/data/repositories/story_repo_local_db.dart';
import 'package:hikayati/features/stories/domain/contracts/story_repository.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class StoriesNotifier extends AsyncNotifier<List<Story>> {
  late final StoryRepository storyRepository;

  Future<void> _initializeRepository() async {
    final database = await ref.read(databaseProvider.future);
    storyRepository = StoryRepoLocalDb(database.storyDao);
  }

  @override
  Future<List<Story>> build() async {
    await _initializeRepository();
    return storyRepository.getStories();
  }
}

final storyNotifierProvider =
    AsyncNotifierProvider<StoriesNotifier, List<Story>>(
      () => StoriesNotifier(),
    );
