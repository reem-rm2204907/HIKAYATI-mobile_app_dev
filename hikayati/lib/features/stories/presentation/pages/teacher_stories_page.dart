import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/navigation/app_router.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';

// Provider for selected filter type
final selectedFilterTypeProvider = StateProvider<String?>((ref) => null);

class TeacherStoriesPage extends ConsumerStatefulWidget {
  const TeacherStoriesPage({super.key});

  @override
  ConsumerState<TeacherStoriesPage> createState() => _TeacherStoriesPageState();
}

class _TeacherStoriesPageState extends ConsumerState<TeacherStoriesPage> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> _deleteStory(
    BuildContext context,
    WidgetRef ref,
    Story story,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Story'),
        content: Text('Are you sure you want to delete "${story.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      try {
        await ref.read(storyNotifierProvider.notifier).deleteStory(story);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Story deleted successfully'),
            backgroundColor: Colors.green,
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting story: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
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
                      'No stories available.\nTap + to add a story.',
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
                    childAspectRatio: 0.85,
                  ),
                  itemCount: stories.length,
                  itemBuilder: (context, index) {
                    final story = stories[index];
                    return Expanded(
                      child: Card(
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
                                      stories[index].imageUrl?.isNotEmpty == true
                                          ? stories[index].imageUrl!
                                          : 'https://via.placeholder.com/150',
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
                              child: Expanded(
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          context.push(
                                            '/storyDetailsPage',
                                            extra: story,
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
                                    Container(
                                      width: 1,
                                      height: 32,
                                      color: Colors.grey[300],
                                    ),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          context.push(
                                            '/storyDetailsPage',
                                            extra: story,
                                          );
                                        },
                                        child: const Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.edit,
                                              size: 16,
                                              color: Colors.blue,
                                            ),
                                            SizedBox(height: 2),
                                            Text(
                                              'Edit',
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.blue,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: 1,
                                      height: 32,
                                      color: Colors.grey[300],
                                    ),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () =>
                                            _deleteStory(context, ref, story),
                                        child: const Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.delete,
                                              size: 16,
                                              color: Colors.red,
                                            ),
                                            SizedBox(height: 2),
                                            Text(
                                              'Delete',
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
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
                      'Error loading books',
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push(AppRouter.addStory.path);
        },
        icon: const Icon(Icons.add),
        label: const Text(
          "Add Story",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
