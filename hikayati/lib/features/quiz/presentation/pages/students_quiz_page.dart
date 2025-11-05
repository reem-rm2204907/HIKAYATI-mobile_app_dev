import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:hikayati/features/quiz/presentation/providers/answer_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/question_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';

class StudentsQuizPage extends ConsumerStatefulWidget {
  final StoryQuiz? quiz;
  const StudentsQuizPage({super.key, required this.quiz});

  @override
  ConsumerState<StudentsQuizPage> createState() => _StudentsQuizPageState();
}

class _StudentsQuizPageState extends ConsumerState<StudentsQuizPage> {
  Story? _story;
  List<Question> _questions = [];
  StoryQuiz? _quiz;
  bool _isLoading = true;
  String? _selectedAns;
  Future<void> _getData() async {
    if (widget.quiz != null) {
      final story = await ref
          .read(storyNotifierProvider.notifier)
          .getStoryById(widget.quiz!.storyId);
      final questions = await ref
          .read(questionNotifierProvider.notifier)
          .getQuestionsForQuiz(widget.quiz!.quizId!);
      if (!mounted) return;
      setState(() {
        _story = story;
        _questions = questions;
        _quiz = widget.quiz;
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getData();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_story == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text("unable to fetch story")),
      );
    }
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text("unable to fetch questions")),
      );
    }

    if (_quiz == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text("No Quiz Found")),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text("${_story!.title} Quiz"), centerTitle: true),
      body: Column(
        children: [
          Center(child: Text("Student Quiz Page")),
          Text("Quiz: ${_quiz!.title} "),
          Text("Question: ${_questions[0].questionStatement}"),
          RadioGroup<String>(
            groupValue: _selectedAns,
            onChanged: (value) => setState(() {
              _selectedAns = value;
            }),
            child: Column(
              children: [
                ListTile(
                  leading: Radio<String>(value: "A"),
                  title: Text("A"),
                ),
                ListTile(
                  leading: Radio<String>(value: "B"),
                  title: Text("B"),
                ),
                ListTile(
                  leading: Radio<String>(value: "C"),
                  title: Text("C"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
