import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/domain/enums/language.dart';
import 'package:hikayati/core/domain/enums/level.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/presentation/pages/edit_section.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/teacher/presentation/providers/current_logged_in_teacher_provider.dart';

class AddStoryDialog extends ConsumerStatefulWidget {
  final Story? story;
  const AddStoryDialog({super.key, this.story});

  @override
  ConsumerState<AddStoryDialog> createState() => _AddStoryDialogState();
}

class _AddStoryDialogState extends ConsumerState<AddStoryDialog> {
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _keywordController = TextEditingController();
  final _pagesController = TextEditingController();
  final _yearController = TextEditingController();
  final _imageController = TextEditingController();
  final _audioController = TextEditingController();

  Language? _language;
  Level? _level;
  bool? _isPublished;
  int? _storyId;
  bool isEdit = false;
  Story? _currentStory;
  late final teacher;

  // Quiz controllers
  final _quizFormKey = GlobalKey<FormState>();
  late TextEditingController _questionController;
  late List<TextEditingController> _choicesControllers;
  late TextEditingController _correctAnswerController;
  int? _selectedQuestionId;

  @override
  void initState() {
    super.initState();
    teacher = ref.read(currentLoggedTeacherProvider);
    isEdit = widget.story != null;

    _questionController = TextEditingController();
    _choicesControllers = List.generate(3, (_) => TextEditingController());
    _correctAnswerController = TextEditingController();

    if (isEdit) {
      _currentStory = widget.story!;
      _titleController.text = _currentStory!.title;
      _authorController.text = _currentStory!.author;
      _language = Language.fromString(_currentStory!.language);
      _level = Level.fromString(_currentStory!.level);
      _keywordController.text = _currentStory!.keywords;
      _pagesController.text = _currentStory!.numberOfPages.toString();
      _yearController.text = _currentStory!.publishedYear.toString();
      _imageController.text = _currentStory!.imageUrl ?? '';
      _audioController.text = _currentStory!.audioUrl ?? '';
      _isPublished = _currentStory!.isPublished;
      _storyId = _currentStory!.storyId;
    }
  }

  bool get _isEditingQuiz => _selectedQuestionId != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit ? "Edit Story" : "Add Story",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.brown[200],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            ExpansionTile(
              title: const Text(
                "Story Metadata",
                style: TextStyle(
                  color: Colors.brown,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              initiallyExpanded: true,
              children: [_buildStoryMetaData()],
            ),
            ExpansionTile(
              title: const Text(
                "Story Sections",
                style: TextStyle(
                  color: Colors.brown,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              children: [
                _currentStory?.storyId == null
                    ? const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text(
                          "Save the story first to edit sections.",
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                      )
                    : SizedBox(
                        height: 400,
                        child: EditStorySectionsPage(
                          story: _currentStory!,
                          hideAppBar: true,
                        ),
                      ),
              ],
            ),
            // ExpansionTile(
            //   title: const Text("Story Quiz"),
            //   children: [
            //     _currentStory?.storyId == null
            //         ? const Padding(
            //             padding: EdgeInsets.all(16.0),
            //             child: Text(
            //               "Save the story first to edit quizzes.",
            //               style: TextStyle(fontSize: 15, color: Colors.grey),
            //             ),
            //           )
            //         : _buildQuizForm(),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoryMetaData() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          TextFormField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: "Title"),
          ),
          TextFormField(
            controller: _authorController,
            decoration: const InputDecoration(labelText: "Author"),
          ),
          DropdownButtonFormField<Language>(
            value: _language,
            decoration: const InputDecoration(labelText: "Language"),
            items: Language.values
                .map((e) => DropdownMenuItem(value: e, child: Text(e.value)))
                .toList(),
            onChanged: (val) => setState(() => _language = val),
          ),
          DropdownButtonFormField<Level>(
            value: _level,
            decoration: const InputDecoration(labelText: "Level"),
            items: Level.values
                .map((e) => DropdownMenuItem(value: e, child: Text(e.value)))
                .toList(),
            onChanged: (val) => setState(() => _level = val),
          ),
          TextFormField(
            controller: _keywordController,
            decoration: const InputDecoration(labelText: "Keywords"),
          ),
          TextFormField(
            controller: _pagesController,
            decoration: const InputDecoration(labelText: "Pages"),
            keyboardType: TextInputType.number,
          ),
          TextFormField(
            controller: _yearController,
            decoration: const InputDecoration(labelText: "Year"),
            keyboardType: TextInputType.number,
          ),
          TextFormField(
            controller: _imageController,
            decoration: InputDecoration(
              labelText: "Cover Image URL",
              suffixIcon: IconButton(
                icon: const Icon(Icons.paste, color: Colors.brown),
                onPressed: () async {
                  final data = await Clipboard.getData(Clipboard.kTextPlain);
                  if (data?.text != null) {
                    setState(() => _imageController.text = data!.text!.trim());
                  }
                },
              ),
            ),
          ),

          TextFormField(
            controller: _audioController,
            decoration: InputDecoration(
              labelText: "Audio URL",
              suffixIcon: IconButton(
                icon: const Icon(Icons.paste, color: Colors.brown),
                onPressed: () async {
                  final data = await Clipboard.getData(Clipboard.kTextPlain);
                  if (data?.text != null) {
                    setState(() => _imageController.text = data!.text!.trim());
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Publish Story:",
            style: TextStyle(
              color: Colors.brown,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
            textAlign: TextAlign.left,
          ),
          Row(
            children: [
              Expanded(
                child: RadioListTile<bool>(
                  title: const Text("Yes"),
                  value: true,
                  groupValue: _isPublished,
                  onChanged: (val) => setState(() => _isPublished = val),
                ),
              ),
              Expanded(
                child: RadioListTile<bool>(
                  title: const Text("No"),
                  value: false,
                  groupValue: _isPublished,
                  onChanged: (val) => setState(() => _isPublished = val),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _addOrUpdateStory,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.brown[200],
              minimumSize: const Size(double.infinity, 50),
            ),
            child: Text(
              isEdit ? "Save Changes" : "Add Story",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizForm() {
    return Form(
      key: _quizFormKey,
      child: Column(
        children: [
          TextFormField(
            controller: _questionController,
            decoration: InputDecoration(
              labelText: _isEditingQuiz
                  ? "Edit your question"
                  : "Add your question",
              border: const OutlineInputBorder(),
            ),
            validator: (value) => value!.trim().isEmpty ? "Required" : null,
          ),
          const SizedBox(height: 16),
          Column(
            children: List.generate(_choicesControllers.length, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TextFormField(
                  controller: _choicesControllers[index],
                  decoration: InputDecoration(
                    labelText: 'Choice ${index + 1}',
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value!.trim().isEmpty ? "Required" : null,
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _correctAnswerController,
            decoration: InputDecoration(
              labelText: _isEditingQuiz
                  ? "Edit the correct answer"
                  : "Add correct answer",
              border: const OutlineInputBorder(),
            ),
            validator: (value) {
              final choices = _choicesControllers
                  .map((c) => c.text.trim())
                  .toList();
              if (!choices.contains(value!.trim())) {
                return "Correct answer must match one of the choices";
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _saveQuiz,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: Text(
              _isEditingQuiz ? "Update Question" : "Add Question",
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveQuiz() async {
    if (!_quizFormKey.currentState!.validate()) return;

    final quizNotifier = ref.read(quizNotifierProvider.notifier);
    final question = Question(
      questionId: _selectedQuestionId,
      storyId: _currentStory!.storyId as int,
      questionStatement: _questionController.text.trim(),
    );
    final answers = _choicesControllers.map((c) {
      return Answer(
        questionId: _selectedQuestionId ?? 0,
        answerText: c.text.trim(),
        isCorrectOption: c.text.trim() == _correctAnswerController.text.trim(),
      );
    }).toList();

    if (_isEditingQuiz) {
      await quizNotifier.updateboth(question, answers);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Question updated successfully"),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      await quizNotifier.addQuestionWithAnswers(
        question: question,
        answers: answers,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Question added successfully"),
          backgroundColor: Colors.green,
        ),
      );
    }

    // Clear after adding/updating
    setState(() {
      _selectedQuestionId = null;
      _questionController.clear();
      _correctAnswerController.clear();
      for (var c in _choicesControllers) c.clear();
    });
  }

  Future<void> _addOrUpdateStory() async {
    final story = _validateStory();
    if (story == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Invalid Inputs"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _storyId ??= DateTime.now().millisecondsSinceEpoch;

    final storyToSave = story.copyWith(storyId: _storyId!);

    if (isEdit) {
      await ref.read(storyNotifierProvider.notifier).editStory(storyToSave);
    } else {
      await ref.read(storyNotifierProvider.notifier).addStory(storyToSave);
    }

    setState(() => _currentStory = storyToSave);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEdit ? "Story Updated Successfully" : "Story Added to Database",
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  Story? _validateStory() {
    final pages = int.tryParse(_pagesController.text) ?? 0;
    final year = int.tryParse(_yearController.text) ?? 0;
    final title = _titleController.text.trim();
    final author = _authorController.text.trim();
    final keywords = _keywordController.text.trim();
    final teacherId = teacher?.teacherId ?? 0;
    final imageUrl = _imageController.text.trim();
    final audioUrl = _audioController.text.trim();

    if (title.isEmpty ||
        author.isEmpty ||
        keywords.isEmpty ||
        _language == null ||
        _level == null ||
        _isPublished == null ||
        pages <= 0 ||
        year < 1000 ||
        year > DateTime.now().year) {
      return null;
    }

    return Story(
      storyId: _storyId ?? DateTime.now().millisecondsSinceEpoch,
      title: title,
      author: author,
      language: _language!.value,
      level: _level!.value,
      keywords: keywords,
      numberOfPages: pages,
      publishedYear: year,
      isPublished: _isPublished!,
      teacherId: teacherId,
      imageUrl: imageUrl,
      audioUrl: audioUrl,
    );
  }
}
