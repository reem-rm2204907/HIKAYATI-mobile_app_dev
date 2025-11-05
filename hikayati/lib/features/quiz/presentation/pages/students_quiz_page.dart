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
  final Map<Question, List<Answer>> _answersMap = {};
  Future<void> _getData() async {
    if (widget.quiz != null) {
      final story = await ref
          .read(storyNotifierProvider.notifier)
          .getStoryById(widget.quiz!.storyId);
      final questions = await ref
          .read(questionNotifierProvider.notifier)
          .getQuestionsForQuiz(widget.quiz!.quizId!);

      questions.forEach((question) async {
        _answersMap[question] = await ref
            .read(answerNotifierProvider.notifier)
            .getAnswersForQuestion(question.questionId!);
      });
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
      body: ListView.builder(
        itemCount: _questions.length,
        itemBuilder: (context, index) {
          final question = _questions[index];
          final answers = _answersMap[question] ?? [];
          String? selectedAns;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 3,
            children: [
              SizedBox(
                width: double.infinity,
                //height: 50,
                child: Card(
                  margin: EdgeInsets.all(8.0),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      question.questionStatement,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ),
              ),
              Card(
                margin: EdgeInsets.all(8),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: RadioGroup<String>(
                    groupValue: selectedAns,
                    onChanged: (value) => setState(() {
                      selectedAns = value;
                    }),
                    child: Column(
                      children: answers
                          .map(
                            (answer) => ListTile(
                              onTap: () => selectedAns = answer.answerText,
                              leading: Radio<String>(
                                activeColor: Colors.blue,
                                value: answer.answerText,
                              ),
                              title: Text(
                                answer.answerText,
                                style: TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              textColor: Colors.blue,
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () =>
                        _submitAnswer(question, answers, selectedAns),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      "Submit Answer",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _submitAnswer(
    Question question,
    List<Answer> answers,
    String? selectedAns,
  ) {}
}
