import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/domain/entities/story_section.dart';
import 'package:hikayati/features/stories/presentation/providers/sections_provider.dart';

class EditStorySectionsPage extends ConsumerStatefulWidget {
  final Story story;

  const EditStorySectionsPage({super.key, required this.story});

  @override
  ConsumerState<EditStorySectionsPage> createState() =>
      _EditStorySectionsPageState();
}

class _EditStorySectionsPageState extends ConsumerState<EditStorySectionsPage> {
  final _imageController = TextEditingController();
  final _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load sections for the current story
    ref
        .read(sectionsNotifierProvider.notifier)
        .loadSections(widget.story.storyId!);
  }

  void _addOrEditSection({StorySection? section}) {
    final isEdit = section != null;
    if (isEdit) {
      _imageController.text = section.imageUrl ?? '';
      _textController.text = section.text;
    } else {
      _imageController.clear();
      _textController.clear();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(isEdit ? 'Edit Section' : 'Add Section'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _imageController,
              decoration: const InputDecoration(
                labelText: 'Image URL',
                prefixIcon: Icon(Icons.image),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _textController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Story Text',
                prefixIcon: Icon(Icons.text_fields),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final text = _textController.text.trim();
              final imageUrl = _imageController.text.trim();
              if (text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Section text cannot be empty'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              final repo = ref.read(sectionsNotifierProvider.notifier);
              if (isEdit) {
                await repo.updateSection(
                  StorySection(
                    sectionId: section!.sectionId,
                    storyId: widget.story.storyId!,
                    text: text,
                    imageUrl: imageUrl.isNotEmpty ? imageUrl : null,
                  ),
                );
              } else {
                await repo.addSection(
                  StorySection(
                    storyId: widget.story.storyId!,
                    text: text,
                    imageUrl: imageUrl.isNotEmpty ? imageUrl : null,
                  ),
                );
              }

              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isEdit ? 'Section updated!' : 'Section added!',
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: Text(isEdit ? 'Save Changes' : 'Add'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteSection(StorySection section) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Section'),
        content: Text('Are you sure you want to delete this section?'),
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

    if (confirmed == true) {
      final repo = ref.read(sectionsNotifierProvider.notifier);
      await repo.deleteSection(section);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Section deleted'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final sectionsAsync = ref.watch(sectionsNotifierProvider);

    // Only show sections for the current story
    List<StorySection> sectionsForCurrentStory = [];
    if (sectionsAsync is AsyncData<List<StorySection>>) {
      sectionsForCurrentStory = sectionsAsync.value
          .where((s) => s.storyId == widget.story.storyId!)
          .toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Sections — ${widget.story.title}'),
        centerTitle: true,
      ),
      body: sectionsAsync.when(
        data: (_) => sectionsForCurrentStory.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Empty: Add Sections to complete your story!",
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () => _addOrEditSection(),
                      icon: const Icon(Icons.add),
                      label: const Text("Add Section"),
                    ),
                  ],
                ),
              )
            : ListView(
                padding: const EdgeInsets.all(12),
                children: sectionsForCurrentStory.map((section) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                    child: ListTile(
                      leading:
                          section.imageUrl != null &&
                              section.imageUrl!.isNotEmpty
                          ? Image.network(
                              section.imageUrl!,
                              width: 50,
                              fit: BoxFit.cover,
                            )
                          : const Icon(Icons.image_not_supported),
                      title: Text(section.text),
                      trailing: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.edit_outlined,
                              color: Colors.blue,
                            ),
                            onPressed: () =>
                                _addOrEditSection(section: section),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.delete_outlined,
                              color: Colors.red,
                            ),
                            onPressed: () => _deleteSection(section),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
        error: (e, _) => Center(child: Text("Error: $e")),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton.icon(
          onPressed: () => _addOrEditSection(),
          icon: const Icon(Icons.add),
          label: const Text("Add New Section"),
        ),
      ),
    );
  }
}
