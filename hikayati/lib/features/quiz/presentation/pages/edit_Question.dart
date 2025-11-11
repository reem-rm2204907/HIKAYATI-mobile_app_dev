
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class EditQuestion extends ConsumerStatefulWidget {
  final Question? q;
  final Answer? ans;
  final Story? story;
  final int? storyId;

  const EditQuestion({
    super.key,
    this.story,
    this.storyId,
    this.q,
    this.ans,
  });

  @override
  ConsumerState<EditQuestion> createState() => _EditQuestionState();
}

class _EditQuestionState extends ConsumerState<EditQuestion> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _question;
  late List<TextEditingController> _choices;
  late TextEditingController _correctAns;

  int? _selectedStoryId;
  int? _selectedQuestionId;

  @override
  void initState() {
    super.initState();

    _correctAns = TextEditingController(text: widget.ans?.answerText ?? '');
    _question = TextEditingController(text: widget.q?.questionStatement ?? '');

    _choices = [
      TextEditingController(),
      TextEditingController(),
      TextEditingController(),
    ];

    _selectedStoryId = widget.story?.storyId ?? widget.storyId;
    _selectedQuestionId = widget.q?.questionId;
  }

  bool get _isEditing => widget.q != null;

  Future<void> saveQuestion() async {
  if (!_formKey.currentState!.validate()) return;

  if (_selectedStoryId == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("No Story Found"),
        backgroundColor: Colors.red,
      ),
    );
    return;
  }

  try {
    final quizNotifier = ref.read(quizNotifierProvider.notifier);

    final q = Question(
      questionId: widget.q?.questionId,
      storyId: _selectedStoryId!,
      questionStatement: _question.text.trim(),
    );

    final answers = _choices.map((choice) {
      return Answer(
        answerId: null,
        questionId: q.questionId ?? 0,
        answerText: choice.text.trim(),
        isCorrectOption: choice.text.trim() == _correctAns.text.trim(),
      );
    }).toList();


    await quizNotifier.updateboth(q,answers);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Question added successfully"),
        backgroundColor: Colors.green,
      ),
    );

    context.pop();
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Error: $e"),
        backgroundColor: Colors.red,
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _question,
                  decoration: const InputDecoration(
                    labelText: 'add your question',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.book),
                  ),
                  validator: (value) =>
                      value!.trim().isEmpty ? "Required" : null,
                ),

                const SizedBox(height: 16),

                Column(
                  children: List.generate(_choices.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TextFormField(
                        controller: _choices[index],
                        decoration: InputDecoration(
                          labelText: 'Choice ${index + 1}',
                          border: const OutlineInputBorder(),
                          prefixIcon: const Icon(Icons.circle),
                        ),
                        validator: (value) =>
                            value!.trim().isEmpty ? "Required" : null,
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _correctAns,
                  decoration: const InputDecoration(
                    labelText: 'add a correct answer for the question',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.check),
                  ),
                  validator: (value) {
                    final choices =
                        _choices.map((c) => c.text.trim()).toList();
                    if (!choices.contains(value!.trim())) {
                      return "Correct answer must match one of the choices";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "Story ID: $_selectedStoryId",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "Question ID: $_selectedQuestionId",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                ElevatedButton(
                  onPressed: saveQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text(
                    "edit Question",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<bool?> showAddEditCategoryDialog(
  BuildContext context, {
  Question? q,
  Answer? ans,
  Story? story,
  int? storyId,
}) {
  return showDialog<bool>(
    context: context,
    builder: (context) => EditQuestion(
      story: story,
      q: q,
      ans: ans,
      storyId: storyId,
    ),
  );
}
