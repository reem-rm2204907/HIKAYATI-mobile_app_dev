import 'package:flutter/material.dart';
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
  String? _selectedFilterType;
  final TextEditingController _searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final storiesData = ref.watch(storyNotifierProvider);
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: SearchBar(
                    controller: _searchController,
                    leading: const Icon(Icons.search),

                    hintText: _selectedFilterType == null
                        ? "Select the type filter to search..."
                        : "Search $_selectedFilterType...",

                    onChanged: (value) {
                      final story = ref.read(storyNotifierProvider.notifier);
                      if (_selectedFilterType == null) {
                        return;
                      }
                      if (value.isEmpty) {
                        story.allStories();
                        return;
                      }

                      switch (_selectedFilterType) {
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
                          icon: Icon(Icons.arrow_drop_down),
                          value: _selectedFilterType,

                          items: [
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
                              setState(() => _selectedFilterType = value);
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
        ],
      ),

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
