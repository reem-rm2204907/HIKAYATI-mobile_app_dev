import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/domain/enums/language.dart';
import 'package:hikayati/core/domain/enums/level.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/teacher/presentation/providers/current_logged_in_teacher_provider.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';

class AddStoryDialog extends ConsumerStatefulWidget {
  final Story? story;
  const AddStoryDialog({super.key, this.story});
  @override
  ConsumerState<AddStoryDialog> createState() => _AddStoryDialog();
}

class _AddStoryDialog extends ConsumerState<AddStoryDialog> {
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  Language? _language;
  Level? _level;
  final _keywordController = TextEditingController();
  final _pagesController = TextEditingController();
  final _yearController = TextEditingController();
  final _imageController = TextEditingController();
  final _audioController = TextEditingController();
  bool? _isPublished;
  late final teacher;
  late bool isEdit;
  int? _storyId;

  @override
  void initState() {
    super.initState();
    teacher = ref.read(currentLoggedTeacherProvider);
    isEdit = widget.story != null;
    if (isEdit) {
      _titleController.text = widget.story!.title;
      _authorController.text = widget.story!.author;
      _language = Language.fromString(widget.story!.language);
      _level = Level.fromString(widget.story!.level);
      _keywordController.text = widget.story!.keywords;
      _pagesController.text = widget.story!.numberOfPages.toString();
      _yearController.text = widget.story!.publishedYear.toString();
      _imageController.text = widget.story!.imageUrl ?? '';
      _audioController.text = widget.story!.audioUrl ?? '';
      _isPublished = widget.story!.isPublished;
      _storyId = widget.story!.storyId;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: isEdit ? Text("Edit Story") : Text("Add New Story"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(6),
        child: SingleChildScrollView(
          child: Column(
            spacing: 8.0,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.title, color: Colors.blue),
                  labelText: "Title",
                  hintText: "Enter story title",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 3),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),
              TextFormField(
                controller: _authorController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person, color: Colors.blue),
                  labelText: "Author",
                  hintText: "Enter story author",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 3),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),
              DropdownButtonFormField<Language>(
                initialValue: _language,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 3),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),

                  labelText: "Language",
                  prefixIcon: Icon(Icons.language, color: Colors.blue),
                ),
                items: Language.values
                    .map(
                      (language) => DropdownMenuItem<Language>(
                        value: language,
                        child: Text(language.value),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() {
                  _language = value;
                }),
              ),
              DropdownButtonFormField<Level>(
                initialValue: _level,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 3),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),

                  labelText: "Level",
                  prefixIcon: Icon(Icons.school, color: Colors.blue),
                ),
                items: Level.values
                    .map(
                      (level) => DropdownMenuItem<Level>(
                        value: level,
                        child: Text(level.value),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() {
                  _level = value;
                }),
              ),
              TextFormField(
                controller: _keywordController,
                decoration: InputDecoration(
                  labelText: "keywords",
                  hintText: "Enter story keywords (e.g: cat,hat)",
                  prefixIcon: Icon(Icons.tag, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 3),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),
              TextFormField(
                controller: _pagesController,
                decoration: InputDecoration(
                  labelText: "Pages",
                  hintText: "Enter number of pages",
                  prefixIcon: Icon(Icons.menu_book, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 3),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),
              TextFormField(
                controller: _imageController,
                decoration: InputDecoration(
                  labelText: "Cover Image",
                  hintText: "Provide Cover Image",
                  prefixIcon: Icon(Icons.image, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 3),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.paste, color: Colors.blue),
                    onPressed: () async {
                      final data = await Clipboard.getData(
                        Clipboard.kTextPlain,
                      );
                      if (data?.text != null) {
                        setState(
                          () => _imageController.text = data!.text!.trim(),
                        );
                      }
                    },
                  ),
                ),
              ),
              TextFormField(
                controller: _imageController,
                decoration: InputDecoration(
                  labelText: "Audio URL",
                  hintText: "Provide MP3 File Link",
                  prefixIcon: Icon(Icons.audio_file, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 3),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.paste, color: Colors.blue),
                    onPressed: () async {
                      final data = await Clipboard.getData(
                        Clipboard.kTextPlain,
                      );
                      if (data?.text != null) {
                        setState(
                          () => _audioController.text = data!.text!.trim(),
                        );
                      }
                    },
                  ),
                ),
              ),
              TextFormField(
                controller: _yearController,
                decoration: InputDecoration(
                  labelText: "Year",
                  hintText: "Enter publication year",
                  prefixIcon: Icon(Icons.calendar_month, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 3),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),
              TextFormField(
                initialValue: teacher?.teacherId.toString() ?? "",
                readOnly: true,
                decoration: InputDecoration(
                  labelText: "TeacherId",

                  prefixIcon: Icon(Icons.badge, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 3),
                  ),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Do you want to publish the story?",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      final story = Story(
                        storyId: _storyId,
                        title: _titleController.text.trim(),
                        author: _authorController.text.trim(),
                        language: _language?.value ?? "",
                        level: _level?.value ?? "",
                        keywords: _keywordController.text.trim(),
                        numberOfPages:
                            int.tryParse(_pagesController.text.trim()) ?? 0,
                        publishedYear:
                            int.tryParse(_yearController.text.trim()) ?? 0,
                        isPublished: _isPublished ?? false,
                        teacherId: teacher?.teacherId ?? 0,
                        imageUrl: _imageController.text.trim(),
                        audioUrl: _audioController.text.trim(),
                      );
                      context.push('/editSection', extra: story);
                    },
                    icon: const Icon(Icons.menu_book_sharp, color: Colors.white),
                    label: const Text(
                      "Edit Sections",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(150, 45),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      final story = Story(
                        storyId: _storyId,
                        title: _titleController.text.trim(),
                        author: _authorController.text.trim(),
                        language: _language?.value ?? "",
                        level: _level?.value ?? "",
                        keywords: _keywordController.text.trim(),
                        numberOfPages:
                            int.tryParse(_pagesController.text.trim()) ?? 0,
                        publishedYear:
                            int.tryParse(_yearController.text.trim()) ?? 0,
                        isPublished: _isPublished ?? false,
                        teacherId: teacher?.teacherId ?? 0,
                        imageUrl: _imageController.text.trim(),
                        audioUrl: _audioController.text.trim(),
                      );
                      context.push('/QuizPage', extra: story);
                    },
                    icon: const Icon(Icons.question_mark_sharp, color: Colors.white),
                    label: const Text(
                      "Edit Quiz",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(150, 45),
                    ),
                  ),
                ],
              ),

              RadioGroup<bool>(
                groupValue: _isPublished,
                onChanged: (value) => setState(() {
                  _isPublished = value;
                }),
                child: Column(
                  children: [
                    ListTile(
                      leading: Radio<bool>(value: true),
                      title: Text("Publish"),
                    ),
                    ListTile(
                      leading: Radio<bool>(value: false),
                      title: Text("Do not publish"),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => _addStory(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    isEdit ? "Save Changes" : "Add Story",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addStory() async {
    final story = _validateInputs();
    if (story != null) {
      isEdit
          ? await ref.read(storyNotifierProvider.notifier).editStory(story)
          : await ref.read(storyNotifierProvider.notifier).addStory(story);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isEdit ? "Story Updated Successfully" : "Story Added to Database",
          ),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
      isEdit ? context.pop() : _refresh();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Invalid Inputs. Please try again"),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Story? _validateInputs() {
    final pages = int.tryParse(_pagesController.text.trim()) ?? 0;
    final year = int.tryParse(_yearController.text.trim()) ?? 0;
    final title = _titleController.text.trim();
    final author = _authorController.text.trim();
    final keywords = _keywordController.text.trim();
    final teacherId = teacher?.teacherId ?? 0;
    final imageUrl = _imageController.text.trim();
    final audioUrl = _audioController.text.trim();
    if (pages <= 0 ||
        year < 1000 ||
        year > DateTime.now().year ||
        _isPublished == null ||
        title.isEmpty ||
        author.isEmpty ||
        _language == null ||
        _level == null ||
        keywords.isEmpty) {
      return null;
    }
    return isEdit
        ? Story(
            storyId: _storyId!,
            isPublished: _isPublished!,
            numberOfPages: pages,
            publishedYear: year,
            title: title,
            author: author,
            language: _language!.value,
            level: _level!.value,
            keywords: keywords,
            teacherId: teacherId,
            imageUrl: imageUrl,
            audioUrl: audioUrl,
          )
        : Story(
            isPublished: _isPublished!,
            numberOfPages: pages,
            publishedYear: year,
            title: title,
            author: author,
            language: _language!.value,
            level: _level!.value,
            keywords: keywords,
            teacherId: teacherId,
            imageUrl: imageUrl,
            audioUrl: audioUrl,
          );
  }

  void _refresh() {
    setState(() {
      _titleController.clear();
      _authorController.clear();
      _keywordController.clear();
      _isPublished = null;
      _yearController.clear();
      _pagesController.clear();
      _language = null;
      _level = null;
    });
  }
}
