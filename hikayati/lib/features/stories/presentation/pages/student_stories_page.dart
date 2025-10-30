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
  void initState() {
    super.initState();
    //ref.read(storyNotifierProvider.notifier).publishedStories();
  }

  @override
  Widget build(BuildContext context) {
    final storiesData = ref.watch(storyNotifierProvider);
    return Column(
      children: [
        // storiesData.when(
        //   data: (stories) =>
        //       Text(" ${stories.length} stories loaded successfully"),
        //   error: (err, stack) => Text("Failed to load stories"),
        //   loading: () => CircularProgressIndicator(),
        // ),
        Wrap(
          spacing: 3.0,
          children: [
            StoryCard(
              imageUrl:
                  'https://upload.wikimedia.org/wikipedia/en/1/10/The_Cat_in_the_Hat.png',
              story: Story(
                isPublished: true,
                numberOfPages: 120,
                publishedYear: 2005,
                title: 'The Cat in The Hat',
                author: 'Dr. Seuss',
                language: 'English',
                level: '1',
                keywords: 'cat',
              ),
            ),
            StoryCard(
              imageUrl:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRytGiyybRfJ0K6Ywzb6RgzGMQ9eeC8F_7rbw&s',
              story: Story(
                isPublished: true,
                numberOfPages: 160,
                publishedYear: 2010,
                title: 'Charlie and the Chocolate Factory',
                author: 'Roald Dahl',
                language: 'English',
                level: '2',
                keywords: 'chocolate',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
