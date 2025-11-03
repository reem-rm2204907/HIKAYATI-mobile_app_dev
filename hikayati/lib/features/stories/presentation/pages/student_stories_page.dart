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
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search, color: Colors.teal),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              hintText: 'Search by title or author...',
            ),
            onChanged: (value) => setState(() {}),
          ),
        ),
        storiesData.when(
          data: (stories) => Wrap(
            spacing: 3.0,
            children: List.generate(
              stories.length,
              (index) => StoryCard(
                imageUrl: stories[index].imageUrl?.isNotEmpty == true
                    ? stories[index].imageUrl!
                    : 'https://via.placeholder.com/150',
                story: stories[index],
              ),
            ),
          ),
          error: (err, stack) =>
              Text("Failed to load stories ${err.toString()}"),
          loading: () => CircularProgressIndicator(),
        ),
      ],
    );
  }
}
