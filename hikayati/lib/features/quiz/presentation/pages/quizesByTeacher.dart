// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:hikayati/features/quiz/domain/entities/answer.dart';
// import 'package:hikayati/features/quiz/domain/entities/question.dart';
// import 'package:hikayati/features/quiz/presentation/providers/question_provider.dart';
// import 'package:hikayati/features/quiz/presentation/providers/answer_provider.dart';
// import 'package:hikayati/features/quiz/presentation/providers/quiz_provider.dart';
// import 'package:hikayati/features/stories/domain/entities/story.dart';

// class Quizesbyteacher extends ConsumerWidget {
//   // final int quizId;
//   final int storyId;
//   final String storyTitle;
//   final Story story;
//   // final int questionId;

//   const Quizesbyteacher({
//     super.key,
//     // required this.quizId,
//     required this.storyId,
//     required this.storyTitle,
//     required this.story
//     // required this.questionId
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
   
    
//     final questionsAsync = ref.watch(questionNotifierProvider); 
//     final answersAsync = ref.read(answerNotifierProvider.notifier);
//     final questionsAsyncData = ref.read(questionNotifierProvider.notifier);
//     //final quizsAsync = ref.read(quizNotifierProvider.notifier);

//     return Scaffold(
//       appBar: AppBar(
//         title: Center(child: Text(storyTitle)),
//         backgroundColor: Colors.blue,
//       ),
//       body: questionsAsync.when(
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (error,stack ) => Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.error_outline, size: 48, color: Colors.red),
//               const SizedBox(height: 16),
//               Text(
//                 'Error loading quiz',
//                 style: Theme.of(context).textTheme.titleLarge,
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 error.toString(),
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(color: Colors.red),
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton.icon(
//                 onPressed: () {
//                   ref.invalidate(questionNotifierProvider); //or questionnotifier or story
//                 },
//                 icon: const Icon(Icons.refresh),
//                 label: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//         data: (data) {
//           final questions = data.where((q) => q.quizId == storyId).toList(); //or here change to storyId
//           // final answer=data.where((a)=>a.questionId==questionId);
//           if (questions.isEmpty) {
//             return const Center(child: Text('No Questions yet.\nTap + to add one.'));
//           }

//           //  List<Answer> answer = [];

//           return ListView.builder(
//             itemCount: questions.length,
//             itemBuilder: (context, index) {
//               final q = questions[index];
//               final qId = q.questionId!;
//               // final answers=answer[qId];
              
                           
//               return Card(
//                 child: Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(q.questionStatement, style: const TextStyle(fontWeight: FontWeight.bold)),
//                       // Text(ans.answerText),
                      


//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () async {
//           await context.pushNamed('QuizPage', extra: {
//             // 'quizId' : quizId,
//             'storyId': storyId,
//           });
//           ref.invalidate(questionNotifierProvider);
//           await ref.read(questionNotifierProvider.notifier).allQuestion();
//         },
//         icon: const Icon(Icons.add, color: Colors.white),
//         label: const Text("Add Questions", style: TextStyle(color: Colors.white)),
//         backgroundColor: Colors.blue,
//       ),
//     );
//   }
// }
