import 'package:hikayati/core/data/databases/daos/section_dao.dart';
import 'package:hikayati/features/stories/domain/contracts/section_repository.dart';
import 'package:hikayati/features/stories/domain/entities/story_section.dart';

class SectionRepoLocalDb implements SectionRepository {
  final SectionDao _sectionDao;

  SectionRepoLocalDb(this._sectionDao);

  @override
  Future<List<StorySection>> getSections(int storyId) =>
      _sectionDao.getSectionsByStoryId(storyId);

  @override
  Future<void> addSection(StorySection section) =>
      _sectionDao.addSection(section);

  @override
  Future<void> updateSection(StorySection section) =>
      _sectionDao.updateSection(section);

  @override
  Future<void> deleteSection(StorySection section) =>
      _sectionDao.deleteSection(section);
}
