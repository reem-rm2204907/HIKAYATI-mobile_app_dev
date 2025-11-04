import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:hikayati/features/quiz/presentation/providers/answer_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/question_provider.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';

class QuizPage extends ConsumerStatefulWidget {
  // final UserRole role;
  final Question? q;
  final int? storyId;
  final Answer? ans;
  final int? quizId;
  final StoryQuiz? storyQuiz;
  final String title;
  
  const QuizPage({
    super.key,
    // required this.role,
    // this.story,
    required this.title,
    this.storyId,
    this.ans,
    this.q,
    this.quizId,
    this.storyQuiz
  });

  @override
  ConsumerState<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends ConsumerState<QuizPage> {
  int _questionCount = 0;
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _question;
  late List<TextEditingController> _choices = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  late TextEditingController _correctAns;
  bool _isCorrect = true;
  bool _isLoading = false;
  
 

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
    
  }

  bool get _isEditing => widget.q != null;

     

  Future<void> saveQuestion() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (widget.storyId! <= 0 ) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No story available"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      
      final quizNotifier = ref.read(quizNotifierProvider.notifier);

      _questionCount++;

      final newQuiz = StoryQuiz(  
        title: widget.title, 
        storyId: widget.storyId!,
        numberOfQuestions: _questionCount,
      );
      await quizNotifier.uploadQuiz(newQuiz);

    final questionNotifier = ref.read(questionNotifierProvider.notifier);
        final newQuestion= Question(
          quizId: newQuiz.storyId, 
          questionStatement: _question.text
      );
      await questionNotifier.addQuestion(newQuestion);

     final answeNotifier = ref.read(answerNotifierProvider.notifier); 
          final newAnswer= Answer(
            questionId: newQuestion.quizId, 
            answerText: _correctAns.text, 
            isCorrectOption: _isCorrect
      );
      await answeNotifier.addAnswer(newAnswer);


      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Question added successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
      context.pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final storiesAsyncVale = ref.watch(storyNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(_isEditing ? 'Edit Book' : 'Add New Book')),
        backgroundColor: Colors.blue,
      ),
      body: storiesAsyncVale.when(
        data: (story) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  //question
                  TextFormField(
                    controller: _question,
                    decoration: const InputDecoration(
                      labelText: 'add your question',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.book),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a question';
                      }
                      return null;
                    },
                  ), 
                  const SizedBox(height: 16),
                  Column(
                    children: List.generate(_choices.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),

                        //choices
                        child: TextFormField(
                          controller: _choices[index],
                          decoration: InputDecoration(
                            labelText: 'Choice ${index + 1}',
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.circle),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter a choice';
                            }
                            return null;
                          },
                        ),
                      );
                    }),
                  ),

                   const SizedBox(height: 16),

                  //add an answer
                  TextFormField(
                    controller: _correctAns,
                    decoration: const InputDecoration(
                      labelText: 'add a correct answer for the question',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter an author name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  //storyId
                TextFormField(
                  initialValue: widget.storyId.toString(),
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: "StoryId",
                    prefixIcon: Icon(Icons.badge, color: Colors.blue),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey, width: 3),
                    ),
                  ),
                ),
                
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed:  saveQuestion,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(
                            _isEditing ? 'Update Question' : 'Add Question',
                            style: const TextStyle(fontSize: 16),
                          ),
                  ),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Error loading categories',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
