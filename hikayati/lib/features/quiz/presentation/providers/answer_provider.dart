import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/features/quiz/domain/contracts/answer_repository.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/presentation/providers/quiz_repo_provider.dart';

class AnswerNotifier extends AsyncNotifier<List<Answer>> {
  late AnswerRepository answerRepo;
  @override
  Future<List<Answer>> build() async {
    answerRepo = await ref.read(answerRepoProvider.future);
    return [];
  }

  Future<void> getAnswersForQuestion(int questionId) async {
    state = const AsyncLoading();
    try {
      final questionAnswers = await answerRepo.getAnswersForQuestion(
        questionId,
      );
      state = AsyncData(questionAnswers);
    } catch (err, stackTrace) {
      state = AsyncError(err, stackTrace);
    }
  }

  
}

final questionNotifierProvider =
    AsyncNotifierProvider<AnswerNotifier, List<Answer>>(() => AnswerNotifier());
