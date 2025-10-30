import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';

class AddStoryDialog extends ConsumerStatefulWidget {
  const AddStoryDialog({super.key});
  @override
  ConsumerState<AddStoryDialog> createState() => _AddStoryDialog();
}

class _AddStoryDialog extends ConsumerState<AddStoryDialog> {
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _langController = TextEditingController();
  String? _level;
  String? _keywords;
  int? _numberOfPages;
  int? _publishedYear;
  bool _isPublished = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final storiesAsync = ref.read(storyNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Add New Story"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 8.0,
          children: [
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: "title",
                hintText: "Enter story title",
                border: OutlineInputBorder(),
              ),
            ),
            TextFormField(
              controller: _authorController,
              decoration: InputDecoration(
                labelText: "author",
                hintText: "Enter story author",
                border: OutlineInputBorder(),
              ),
            ),
            TextFormField(
              controller: _langController,
              decoration: InputDecoration(
                labelText: "language",
                hintText: "Enter story language",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
