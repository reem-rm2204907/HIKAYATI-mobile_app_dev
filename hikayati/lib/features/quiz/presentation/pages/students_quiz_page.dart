// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:hikayati/features/quiz/domain/entities/answer.dart';
// import 'package:hikayati/features/quiz/domain/entities/question.dart';
// import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
// import 'package:hikayati/features/quiz/presentation/providers/answer_provider.dart';
// import 'package:hikayati/features/quiz/presentation/providers/question_provider.dart';
// import 'package:hikayati/features/stories/domain/entities/story.dart';
// import 'package:hikayati/features/stories/presentation/providers/stories_provider.dart';

// class StudentsQuizPage extends ConsumerStatefulWidget {
//   final StoryQuiz? quiz;
//   const StudentsQuizPage({super.key, required this.quiz});

//   @override
//   ConsumerState<StudentsQuizPage> createState() => _StudentsQuizPageState();
// }

// class _StudentsQuizPageState extends ConsumerState<StudentsQuizPage> {
//   Story? _story;
//   List<Question> _questions = [];
//   StoryQuiz? _quiz;
//   bool _isLoading = true;
//   final Map<Question, List<Answer>> _answersMap = {};
//   String? selectedAns;
//   bool _isCorrect = false;
//   bool _submitted = false;
//   Future<void> _getData() async {
//     if (widget.quiz != null) {
//       final story = await ref
//           .read(storyNotifierProvider.notifier)
//           .getStoryById(widget.quiz!.storyId);
//       final questions = await ref
//           .read(questionNotifierProvider.notifier)
//           .getQuestionsForStory(widget.quiz!.quizId!);
//       questions.forEach((question) async {
//         _answersMap[question] = await ref
//             .read(answerNotifierProvider.notifier)
//             .getAnswersList(question.questionId!);
//       });
//       if (!mounted) return;
//       setState(() {
//         _story = story;
//         _questions = questions;
//         _quiz = widget.quiz;
//         _isLoading = false;
//       });
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _getData();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_isLoading) {
//       return Scaffold(body: Center(child: CircularProgressIndicator()));
//     }
//     if (_story == null) {
//       return Scaffold(
//         appBar: AppBar(),
//         body: Center(child: Text("unable to fetch story")),
//       );
//     }
//     if (_questions.isEmpty) {
//       return Scaffold(
//         appBar: AppBar(),
//         body: Center(child: Text("unable to fetch questions")),
//       );
//     }

//     if (_quiz == null) {
//       return Scaffold(
//         appBar: AppBar(),
//         body: Center(child: Text("No Quiz Found")),
//       );
//     }
//     return Scaffold(
//       appBar: AppBar(title: Text("${_story!.title} Quiz"), centerTitle: true),
//       body: ListView.builder(
//         itemCount: _questions.length,
//         itemBuilder: (context, index) {
//           final question = _questions[index];
//           final answers = _answersMap[question] ?? [];

//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             spacing: 3,
//             children: [
//               SizedBox(
//                 width: double.infinity,
//                 child: Card(
//                   margin: EdgeInsets.all(8.0),
//                   color: Colors.white,
//                   elevation: 15.0,
//                   child: Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "Q${index + 1}: ${question.questionStatement}",
//                           style: TextStyle(
//                             fontSize: 25,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 20),
//                         ...answers.map(
//                           (answer) => InkWell(
//                             onTap: () {
//                               setState(() {
//                                 selectedAns = answer.answerText;
//                               });
//                             },
//                             child: SizedBox(
//                               width: double.infinity,
//                               child: Card(
//                                 margin: EdgeInsets.all(8.0),
//                                 color: (selectedAns == answer.answerText)
//                                     ? Colors.blue
//                                     : Colors.white,
//                                 child: Padding(
//                                   padding: const EdgeInsets.all(16.0),
//                                   child: Text(
//                                     answer.answerText,
//                                     style: TextStyle(
//                                       color: (selectedAns == answer.answerText)
//                                           ? Colors.white
//                                           : Colors.black,
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 25,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),

//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       if (selectedAns == null) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text("please select an answer"),
//                             backgroundColor: Colors.red,
//                             duration: Durations.long1,
//                           ),
//                         );
//                       } else {
//                         _submitted = true;
//                         _isCorrect =
//                             answers
//                                 .firstWhere((answer) => answer.isCorrectOption)
//                                 .answerText ==
//                             selectedAns;
//                         setState(() {});
//                       }
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child: Text(
//                       "Submit Answer",
//                       style: TextStyle(
//                         fontSize: 25,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               if (_isCorrect && _submitted)
//                 Text(
//                   "your answer is correct",
//                   style: TextStyle(color: Colors.green, fontSize: 18),
//                 ),
//               if (!_isCorrect && _submitted)
//                 Text(
//                   "your answer is incorrect",
//                   style: TextStyle(color: Colors.red, fontSize: 18),
//                 ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
