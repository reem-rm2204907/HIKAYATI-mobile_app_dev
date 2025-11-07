import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/stories/domain/contracts/section_repository.dart';
import 'package:hikayati/features/stories/domain/entities/story_section.dart';
import 'package:hikayati/features/stories/presentation/providers/sections_repo_provider.dart';

class SectionsNotifier extends AsyncNotifier<List<StorySection>> {
  late SectionRepository sectionRepository;
  late int myStoryId;

  void setStoryId(int storyId) {
    myStoryId = storyId;
  }

  @override
  Future<List<StorySection>> build() async {
    sectionRepository = await ref.read(sectionRepoProvider.future);
    // start with an empty list
    return [];
  }

  Future<void> loadSections(int storyId) async {
    state = const AsyncLoading();
    try {
      final sections = await sectionRepository.getSections(storyId);
      state = AsyncData(sections);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> addSection(StorySection section) async {
    state = const AsyncLoading();
    try {
      await sectionRepository.addSection(section);
      final sections = await sectionRepository.getSections(section.storyId);
      state = AsyncData(sections);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> updateSection(StorySection section) async {
    state = const AsyncLoading();
    try {
      await sectionRepository.updateSection(section);
      final sections = await sectionRepository.getSections(section.storyId);
      state = AsyncData(sections);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }

  Future<void> deleteSection(StorySection section) async {
    state = const AsyncLoading();
    try {
      await sectionRepository.deleteSection(section);
      final sections = await sectionRepository.getSections(section.storyId);
      state = AsyncData(sections);
    } catch (err, st) {
      state = AsyncError(err, st);
    }
  }
}

final sectionsNotifierProvider =
    AsyncNotifierProvider<SectionsNotifier, List<StorySection>>(
      () => SectionsNotifier(),
    );
