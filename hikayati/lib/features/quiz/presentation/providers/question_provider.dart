import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/quiz/domain/contracts/question_repository.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_repo_provider.dart';

class QuestionNotifier extends AsyncNotifier<List<Question>> {
  late QuestionRepository questionRepo;
  @override
  Future<List<Question>> build() async {
    questionRepo = await ref.read(questionRepoProvider.future);
    return await questionRepo.getQuestions();
  }
}

final questionNotifierProvider =
    AsyncNotifierProvider<QuestionNotifier, List<Question>>(
      () => QuestionNotifier(),
    );
