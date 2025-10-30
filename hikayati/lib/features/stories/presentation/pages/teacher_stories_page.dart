import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/navigation/app_router.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';

class TeacherStoriesPage extends ConsumerStatefulWidget {
  const TeacherStoriesPage({super.key});

  @override
  ConsumerState<TeacherStoriesPage> createState() => _StoriesPage();
}

class _StoriesPage extends ConsumerState<TeacherStoriesPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final storiesData = ref.watch(storyNotifierProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push(AppRouter.addStory.path);
        },
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
