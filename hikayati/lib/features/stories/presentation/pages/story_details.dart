import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:hikayati/core/domain/enums/user_role.dart";
import "package:hikayati/core/navigation/app_router.dart";
import "package:hikayati/features/quiz/domain/entities/answer.dart";
import "package:hikayati/features/quiz/domain/entities/question.dart";
import "package:hikayati/features/quiz/domain/entities/story_quiz.dart";
import "package:hikayati/features/quiz/presentation/providers/answer_provider.dart";
import "package:hikayati/features/quiz/presentation/providers/question_provider.dart";
import "package:hikayati/features/quiz/presentation/providers/quiz_provider.dart";
import "package:hikayati/features/stories/domain/entities/story.dart";
import "package:hikayati/features/stories/presentation/providers/sections_provider.dart";

class StoryDetails extends ConsumerStatefulWidget {
  final Story story;
  final UserRole role;

  StoryDetails({super.key, required this.story, required this.role});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _StoryDetailsState();
}

class _StoryDetailsState extends ConsumerState<StoryDetails> {
  @override
  void initState() {
    super.initState();
    // Ensure sections load when the screen opens
    Future(() {
      ref
          .read(sectionsNotifierProvider.notifier)
          .loadSections(widget.story.storyId!);
    });
  }

  @override
  Widget build(BuildContext context) {
    final sectionsAsync = ref.watch(sectionsNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Story Details: ${widget.story.title}",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ExpansionTile(
              title: Text("Story Information"),
              leading: Icon(Icons.info_outline),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Title:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(widget.story.title),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Author: ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(widget.story.author),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Language: ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(widget.story.language),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Level: ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(widget.story.level),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Keywords: ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(widget.story.keywords),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Number of Pages: ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(widget.story.numberOfPages.toString()),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Publication Year: ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(widget.story.publishedYear.toString()),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              "Read ${widget.story.title} by ${widget.story.author}",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 81, 81, 81),
                fontSize: 16,
              ),
              textAlign: TextAlign.left,
            ),
            const SizedBox(height: 10),
            sectionsAsync.when(
              data: (sections) {
                final sectionsForCurrentStory = sections
                    .where((s) => s.storyId == widget.story.storyId!)
                    .toList();
                if (sectionsForCurrentStory.isEmpty) {
                  return Center(
                    child: Text(
                      "No sections available.",
                      style: TextStyle(fontSize: 16),
                    ),
                  );
                }
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: sectionsForCurrentStory.map((section) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (section.imageUrl != null &&
                                section.imageUrl!.isNotEmpty)
                              Image.network(
                                section.imageUrl!,
                                fit: BoxFit.cover,
                              ),
                            if (section.text.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8.0,
                                ),
                                child: Text(
                                  section.text,
                                  style: TextStyle(fontSize: 16),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            Divider(),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                );
              },
              error: (e, _) => Center(child: Text("Error: $e")),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => (widget.role == UserRole.student)
                    ? _takeQuiz(context, ref)
                    : _editQuiz(context, ref),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  (widget.role == UserRole.student) ? "Take Quiz" : "Edit Quiz",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (widget.role == UserRole.teacher)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.push(
                      AppRouter.editSection.path,
                      extra: widget.story,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  label: const Text(
                    "Edit Sections",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  _takeQuiz(BuildContext context, WidgetRef ref) async {}

  _editQuiz(BuildContext context, WidgetRef ref) async {
    // final quiz = await ref
    //   .read(quizNotifierProvider.notifier)
    //   .getQuizById(widget.story.storyId!); // implement this if you don't have it

    // final quizId = quiz?.quizId!;

    context.pushNamed(
      'quizesByTeacher',
      extra: {
        // 'quizId': quizId,
        'storyId': widget.story.storyId!,
        'title': widget.story.title,
        'story': widget.story,
      },
    );
  }
}
