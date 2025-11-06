import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/stories/domain/contracts/story_repository.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_repo_provider.dart';

class StoriesNotifier extends AsyncNotifier<List<Story>> {
  late StoryRepository storyRepository;

  @override
  Future<List<Story>> build() async {
    storyRepository = await ref.read(storyRepoProvider.future);
    return await storyRepository.getPublishedStories();
  }

  Future<void> addStory(Story story) async {
    state = const AsyncLoading();
    try {
      await storyRepository.addStory(story);
      state = AsyncData(await storyRepository.getStories());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> allStories() async {
    //publishe and not published stories
    state = const AsyncLoading();
    try {
      final stories = await storyRepository.getStories();
      state = AsyncData(stories);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> publishedStories() async {
    //publishe stories
    state = AsyncLoading();
    try {
      final pubstories = await storyRepository.getPublishedStories();
      state = AsyncData(pubstories);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> deleteStory(Story story) async {
    state = const AsyncLoading();
    try {
      await storyRepository.deleteStory(story);
      state = AsyncData(await storyRepository.getStories());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> editStory(Story story) async {
    state = const AsyncLoading();
    try {
      await storyRepository.editStory(story);
      state = AsyncData(await storyRepository.getStories());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> publishStory(int id) async {
    state = const AsyncLoading();
    try {
      await storyRepository.publishStory(id);
      state = AsyncData(await storyRepository.getStories());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  // by language
  Future<void> filterByLanguage(String language) async {
    state = const AsyncLoading();
    try {
      final filteredlist = await storyRepository.getStoriesByLanguage(language);
      state = AsyncData(filteredlist);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  // by level
  Future<void> filterByLevel(String level) async {
    state = const AsyncLoading();
    try {
      final filteredlevel = await storyRepository.getStoriesByLevel(level);
      state = AsyncData(filteredlevel);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  //by title
  Future<void> filterByTitle(String title) async {
    state = const AsyncLoading();
    try {
      final filteredByTitle = await storyRepository.getStoriesByTitle(title);
      state = AsyncData(filteredByTitle);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<Story?> getStoryById(int id) async {
    try {
      return await storyRepository.getStoryById(id);
    } catch (err, st) {
      state = AsyncError(err, st);
      return null;
    }
  }

  Future<void> attachQuizToStory(int quizId, int storyId) async {
  state = const AsyncLoading();
    try {
      await storyRepository.attachQuizToStory(quizId,storyId);
      state = AsyncData(await storyRepository.getStories());
    } catch (err, st) {
      state = AsyncError(err, st);
    }
    
  }
}



final storyNotifierProvider =
    AsyncNotifierProvider<StoriesNotifier, List<Story>>(
      () => StoriesNotifier(),
    );
