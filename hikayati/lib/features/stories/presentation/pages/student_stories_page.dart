import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:hikayati/core/domain/enums/user_role.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';
import 'package:go_router/go_router.dart';


final selectedFilterTypeProvider = StateProvider<String?>((ref) => null);
class StudentStoriesPage extends ConsumerStatefulWidget {
  const StudentStoriesPage({super.key});

  @override
  ConsumerState<StudentStoriesPage> createState() => _StudentStoriesPageState();
}

class _StudentStoriesPageState extends ConsumerState<StudentStoriesPage> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final storiesData = ref.watch(storyNotifierProvider);
    final selectedFilterType = ref.watch(selectedFilterTypeProvider);

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: SearchBar(
                    controller: searchController,
                    leading: const Icon(Icons.search),
                    hintText: selectedFilterType == null
                        ? "Select the type filter to search..."
                        : "Search $selectedFilterType...",
                    onChanged: (value) {
                      final story = ref.read(storyNotifierProvider.notifier);

                      if (selectedFilterType == null) {
                        return;
                      }

                      if (value.isEmpty) {
                        story.allStories();
                        return;
                      }

                      switch (selectedFilterType) {
                        case "Level":
                          story.filterByLevel(value);
                          break;
                        case "Title":
                          story.filterByTitle(value);
                          break;
                        case "Language":
                          story.filterByLanguage(value);
                          break;
                      }
                    },
                    trailing: [
                      DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          icon: const Icon(Icons.arrow_drop_down),
                          value: selectedFilterType,
                          items: const [
                            DropdownMenuItem(
                              value: "Title",
                              child: Text("Title"),
                            ),
                            DropdownMenuItem(
                              value: "Level",
                              child: Text("Level"),
                            ),
                            DropdownMenuItem(
                              value: "Language",
                              child: Text("Language"),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              ref
                                      .read(selectedFilterTypeProvider.notifier)
                                      .state =
                                  value;
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: storiesData.when(
              data: (stories) {
                if (stories.isEmpty) {
                  return const Center(
                    child: Text(
                      'No stories available.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),
                  );
                }
                return GridView.builder(
                  padding: const EdgeInsets.all(16.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16.0,
                    mainAxisSpacing: 16.0,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: stories.length,
                  itemBuilder: (context, index) {
                    final story = stories[index];
                    debugPrint("Id: ${story.storyId}");
                    return Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.network(
                                    story.imageUrl?.isNotEmpty == true
                                        ? story.imageUrl!
                                        : 'https://via.placeholder.com/150',
                                    height: 100,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    story.title,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    story.language,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const Divider(height: 1),
                          SizedBox(
                            height: 38,
                            child: Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      context.push(
                                        '/storyDetailsPage',
                                        extra: {
                                          'story': story,
                                          'role': UserRole.student,
                                        },
                                      );
                                    },
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.visibility,
                                          size: 16,
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.primary,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          'View',
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Story downloaded successfully',
                                          ),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    },
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.download,
                                          size: 16,
                                          color: Colors.pink,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          'Download',
                                          style: TextStyle(
                                            fontSize: 8,
                                            color: Colors.pink,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Error loading stories',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      error.toString(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () {
                        ref.invalidate(storyNotifierProvider);
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
      ),
    );
  }
}
