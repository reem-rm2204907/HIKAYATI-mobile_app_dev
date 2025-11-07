import 'dart:async';
import 'package:hikayati/core/data/databases/daos/answer_dao.dart';
import 'package:hikayati/core/data/databases/daos/question_dao.dart';
import 'package:hikayati/core/data/databases/daos/quiz_dao.dart';
import 'package:hikayati/core/data/databases/daos/section_dao.dart';
import 'package:hikayati/core/data/databases/daos/story_dao.dart';
import 'package:hikayati/core/data/databases/daos/teacher_dao.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/domain/entities/story_section.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:floor/floor.dart';

part 'app_database.g.dart'; // Generated code

@Database(version: 3, entities: [Story, StoryQuiz, Teacher, Question, Answer, StorySection] )
abstract class AppDatabase extends FloorDatabase {
  TeacherDao get teacherDao;
  StoryDao get storyDao;
  //QuizDao get quizDao;
  QuestionDao get questionDao;
  AnswerDao get answerDao;
  SectionDao get sectionDao;
}
