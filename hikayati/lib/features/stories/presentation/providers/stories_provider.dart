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
    return storyRepository.getPublishedStories();
  }

  Future<void> addStory(Story story) async {
    state = AsyncLoading();
    try {
      await storyRepository.addStory(story);
      state = AsyncData(await storyRepository.getStories());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> allStories() async {
    //publishe and not published stories
    state = AsyncLoading();
    try {
      final stories = await storyRepository.getStories();
      state = AsyncData(stories);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> publishedStories() async {
    //publishe and not published stories
    state = AsyncLoading();
    try {
      final pubstories = await storyRepository.getPublishedStories();
      state = AsyncData(pubstories);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> deleteStory(Story story) async {
    state = AsyncLoading();
    try {
      await storyRepository.deleteStory(story);
      state = AsyncData(await storyRepository.getStories());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> publishStory(int id) async {
    state = AsyncLoading();
    try {
      await storyRepository.publishStory(id);
      state = AsyncData(await storyRepository.getStories());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  // by language
  Future<void> filterByLanguage(String language) async {
    state = AsyncLoading();
    try {
      final filteredlist = await storyRepository.getStoriesByLanguage(language);
      state = AsyncData(filteredlist);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  // by level
  Future<void> filterByLevel(String level) async {
    state = AsyncLoading();
    try {
      final filteredlevel = await storyRepository.getStoriesByLevel(level);
      state = AsyncData(filteredlevel);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  //by title
  Future<void> filterByTitle(String title) async {
    state = AsyncLoading();
    try {
      final filteredByTitle = await storyRepository.getStoriesByTitle(title);
      state = AsyncData(filteredByTitle);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }
}

final storyNotifierProvider =
    AsyncNotifierProvider<StoriesNotifier, List<Story>>(
      () => StoriesNotifier(),
    );
