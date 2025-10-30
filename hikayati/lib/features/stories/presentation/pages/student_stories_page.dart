import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';
import 'package:hikayati/features/stories/presentation/widgets/story_card.dart';

class StudentStoriesPage extends ConsumerStatefulWidget {
  const StudentStoriesPage({super.key});

  @override
  ConsumerState<StudentStoriesPage> createState() => _StoriesPage();
}

class _StoriesPage extends ConsumerState<StudentStoriesPage> {
  @override
  Widget build(BuildContext context) {
    final storiesData = ref.watch(storyNotifierProvider);
    return Column(
      children: [
        storiesData.when(
          data: (stories) => Text(" $stories stories loaded successfully"),
          error: (err, stack) =>
              Text("Failed to load stories ${err.toString()}"),
          loading: () => CircularProgressIndicator(),
        ),
        Wrap(spacing: 3.0, children: [
           
          ],
        ),
      ],
    );
  }
}
