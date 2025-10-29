import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';

class StudentStoriesPage extends ConsumerStatefulWidget {
  const StudentStoriesPage({super.key});

  @override
  ConsumerState<StudentStoriesPage> createState() => _StoriesPage();
}

class _StoriesPage extends ConsumerState<StudentStoriesPage> {
  @override
  void initState() {
    super.initState();
    ref.read(storyNotifierProvider.notifier).publishedStories();
  }

  @override
  Widget build(BuildContext context) {
    final storiesData = ref.watch(storyNotifierProvider);

    return Text("test");
  }
}
