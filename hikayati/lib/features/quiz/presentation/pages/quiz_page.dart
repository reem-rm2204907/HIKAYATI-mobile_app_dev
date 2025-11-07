// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:hikayati/features/quiz/domain/entities/answer.dart';
// import 'package:hikayati/features/quiz/domain/entities/question.dart';
// import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
// import 'package:hikayati/features/quiz/presentation/providers/answer_provider.dart';
// import 'package:hikayati/features/quiz/presentation/providers/question_provider.dart';
// import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
// import 'package:hikayati/features/stories/domain/entities/story.dart';
// import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';

// class QuizPage extends ConsumerStatefulWidget {
//   // final UserRole role;
//   final Question? q;
//   final int? storyId;
//   final Answer? ans;
//   final int? quizId;
//   final Story? story;
//   final StoryQuiz? storyQuiz;
//   final String? storyTitle;
//   final int? questionId;

//   const QuizPage({
//     super.key,
//     // required this.role,
//     this.story,
//      this.storyTitle,
//     this.storyId,
//     this.ans,
//     this.q,
//     this.quizId,
//     this.storyQuiz,
//     this.questionId
//   });

//   @override
//   ConsumerState<QuizPage> createState() => _QuizPageState();
// }

// class _QuizPageState extends ConsumerState<QuizPage> {
//   int _questionCount = 0;
//   final _formKey = GlobalKey<FormState>();
//   late TextEditingController _question;
//   late List<TextEditingController> _choices = [
//     TextEditingController(),
//     TextEditingController(),
//     TextEditingController(),
//   ];
//   late TextEditingController _correctAns;
//   bool _isCorrect = true;
//   bool _isLoading = false;
//   int? _selectedStoryId;
//   int? _selectedQuizId;
//   int? _selectedQuestionId;

//   @override
//   void initState() {
//     super.initState();
//     _correctAns = TextEditingController(text: widget.ans?.answerText ?? '');
//     _question = TextEditingController(text: widget.q?.questionStatement ?? '');
//     _choices = [
//       TextEditingController(),
//       TextEditingController(),
//       TextEditingController(),
//     ];
//       _selectedStoryId = widget.story?.storyId ?? widget.storyId ; 
//       _selectedQuizId = widget.storyQuiz?.quizId ?? widget.quizId;
//       _selectedQuestionId = widget.q?.questionId ?? widget.questionId;
//   }

//   bool get _isEditing => widget.q != null;


//   Future<void> saveQuestion() async {
//     if (!_formKey.currentState!.validate()) {
//       return;
//     }
//     if (_selectedStoryId == null) {
//   ScaffoldMessenger.of(context).showSnackBar(
//     const SnackBar(
//       content: Text("No Story Available "),
//       backgroundColor: Colors.red,
//     ),
//   );
//   return;
// }

//     // setState(() {
//     //   _isLoading = true;
//     // });

//     try {
//       final quizNotifier = ref.read(quizNotifierProvider.notifier);
//       // _questionCount++;

//       await quizNotifier.uploadQuiz(
//         StoryQuiz(
//           quizId: widget.storyQuiz?.quizId,
//           title: "storyTitle",
//           storyId: _selectedStoryId!,               
//           numberOfQuestions: 4,
//         ),
//       );

//       final questionNotifier = ref.read(questionNotifierProvider.notifier);
//       await questionNotifier.addQuestion(
//       Question(
//         questionId: widget.q?.questionId,
//         quizId: _selectedQuizId!,               
//         questionStatement: _question.text,
//       ),
//     );

     
//     //  if (_selectedQuestionId != null) {
//       final answerNotifier = ref.read(answerNotifierProvider.notifier);
//       await answerNotifier.addAnswer(
//       Answer(
//       answerId: widget.ans?.answerId,
//       questionId: _selectedQuestionId!, 
//       answerText: _correctAns.text,
//       isCorrectOption: _isCorrect,
//           ),
//         );
//       // }

//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Question added successfully'),
//             backgroundColor: Colors.green,
//           ),
//         );
//       }
//       context.pop();
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
//         );
//       }
//     } 
//     // finally {
//     //   if (mounted) {
//     //     setState(() {
//     //       _isLoading = false;
//     //     });
//     //   }
//     // }
//   } 

//   @override
//   Widget build(BuildContext context) {
//     final storiesAsyncVale = ref.watch(storyNotifierProvider);

//     return Scaffold(
//       appBar: AppBar(
//         title: Center(child: Text(_isEditing ? 'Edit Quiz' : 'Add New Quiz')),
//         backgroundColor: Colors.blue,
//       ),
//       body: storiesAsyncVale.when(
//         data: (story) {
//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(16.0),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [

//                   //question
//                   TextFormField(
//                     controller: _question,
//                     decoration: const InputDecoration(
//                       labelText: 'add your question',
//                       border: OutlineInputBorder(),
//                       prefixIcon: Icon(Icons.book),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return 'Please enter a question';
//                       }
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 16),
//                   Column(
//                     children: List.generate(_choices.length, (index) {
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 12.0),
//                         //choices
//                         child: TextFormField(
//                           controller: _choices[index],
//                           decoration: InputDecoration(
//                             labelText: 'Choice ${index + 1}',
//                             border: const OutlineInputBorder(),
//                             prefixIcon: const Icon(Icons.circle),
//                           ),
//                           validator: (value) {
//                             if (value == null || value.trim().isEmpty) {
//                               return 'Please enter a choice';
//                             }
//                             return null;
//                           },
//                         ),
//                       );
//                     }),
//                   ),
//                   const SizedBox(height: 16),

//                   //add an the correct answer
//                   TextFormField(
//                     controller: _correctAns,
//                     decoration: const InputDecoration(
//                       labelText: 'add a correct answer for the question',
//                       border: OutlineInputBorder(),
//                       prefixIcon: Icon(Icons.person),
//                     ),
//                     validator: (value) {
//                       final choices=_choices.map((choice)=>choice.text.trim()).toList();
//                       if (value == null || value.trim().isEmpty) {
//                         return 'Please enter the correct answer';
//                       }if (!choices.contains(value.trim())){
//                         _isCorrect=false;
//                         return 'Correct answers must match one of the intered choices';
//                       }
//                       _isCorrect=true;
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 16),

//                   //storyId
//                   TextFormField(
//                     initialValue:  _selectedStoryId.toString() ,
//                     readOnly: true,
//                     decoration: InputDecoration(
//                       labelText: "StoryId",
//                       prefixIcon: const Icon(Icons.badge, color: Colors.blue),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(color: Colors.grey, width: 3),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 16),

//                   //storyId
//                   TextFormField(
//                     initialValue:  _selectedQuizId.toString() ,
//                     readOnly: true,
//                     decoration: InputDecoration(
//                       labelText: "QuizId",
//                       prefixIcon: const Icon(Icons.badge, color: Colors.blue),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(color: Colors.grey, width: 3),
//                       ),
//                     ),
//                   ),
                  
//                    const SizedBox(height: 16),
                
//                   //storyId
//                   TextFormField(
//                     initialValue:  _selectedQuestionId.toString() ,
//                     readOnly: true,
//                     decoration: InputDecoration(
//                       labelText: "QUESTIONId",
//                       prefixIcon: const Icon(Icons.badge, color: Colors.blue),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(color: Colors.grey, width: 3),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 32),
//                   ElevatedButton(
//                     onPressed: saveQuestion,
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       backgroundColor: Colors.blue,
//                       foregroundColor: Colors.white,
//                     ),
//                     child: 
//                     // _isLoading ?
//                          const SizedBox(
//                            child: Text(
//                             'Add Question',
//                             style: const TextStyle(fontSize: 16),
//                           ),
//                           )  
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//         loading: () => const Center(
//           child: CircularProgressIndicator(),
//         ),
//         error: (error, stack) => Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.error_outline, size: 48, color: Colors.red),
//               const SizedBox(height: 16),
//               Text(
//                 'Error loading categories',
//                 style: Theme.of(context).textTheme.titleLarge,
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 error.toString(),
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(color: Colors.red),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
