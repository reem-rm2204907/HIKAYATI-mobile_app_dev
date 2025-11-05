import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/data/databases/database_provider.dart';
import 'package:hikayati/features/stories/data/repositories/section_repo_local_db.dart';
import 'package:hikayati/features/stories/domain/contracts/section_repository.dart';

final sectionRepoProvider = FutureProvider<SectionRepository>((ref) async {
  final db = await ref.watch(databaseProvider.future);
  return SectionRepoLocalDb(db.sectionDao);
});
