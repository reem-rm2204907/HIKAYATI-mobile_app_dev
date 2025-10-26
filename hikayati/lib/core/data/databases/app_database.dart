import 'dart:async';
import 'package:hikayati/core/data/databases/daos/learner_dao.dart';
import 'package:hikayati/core/data/databases/daos/quiz_dao.dart';
import 'package:hikayati/core/data/databases/daos/story_dao.dart';
import 'package:hikayati/core/data/databases/daos/teacher_dao.dart';
import 'package:hikayati/features/learner/domain/entities/learner.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:floor/floor.dart';

part 'app_database.g.dart'; // Generated code

@Database(version: 1, entities: [Story, StoryQuiz, Teacher, Learner])
abstract class AppDatabase extends FloorDatabase {
  TeacherDao get teacherDao;
  StoryDao get categoryDao;
  QuizDao get storyDao;
  LearnerDao get learnerDao;
}
