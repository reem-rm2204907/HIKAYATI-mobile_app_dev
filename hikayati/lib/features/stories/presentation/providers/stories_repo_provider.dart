import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/data/databases/database_provider.dart';
import 'package:hikayati/features/stories/data/repositories/story_repo_local_db.dart';
import 'package:hikayati/features/stories/domain/contracts/story_repository.dart';

final storyRepoProvider = FutureProvider<StoryRepository>((ref) async {
  final db = await ref.watch(databaseProvider.future);
  return StoryRepoLocalDb(db.storyDao);
});
