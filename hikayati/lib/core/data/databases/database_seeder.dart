
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hikayati/core/data/databases/app_database.dart';
import 'package:hikayati/features/quiz/domain/entities/answer.dart';
import 'package:hikayati/features/quiz/domain/entities/question.dart';
import 'package:hikayati/features/quiz/domain/entities/story_quiz.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';
import 'package:hikayati/features/stories/domain/entities/story_section.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

class DatabaseSeeder {
  static Future<void> seedDatabase(AppDatabase database) async {
    final teachers = await database.teacherDao.getTeachers();
    final stories = await database.storyDao.getStories();
    if (teachers.isNotEmpty && stories.isNotEmpty){
      return; // already initialized
    }
    await _initializeTeachers(database);
    await _initializeStories(database); 
    await _initializeQuizzes(database);
    await _initializeQuestions(database);
    await _initializeAnswers(database);
    await _initializeSections(database);
  }

  static _initializeTeachers(AppDatabase database) async {
    final jsonRaw = await rootBundle.loadString('assets/data/teachers.json');
    final List<dynamic> jsonList = json.decode(jsonRaw);
    final teachers = jsonList.map((j) => Teacher.fromJson(j)).toList();
    await database.teacherDao.insertTeachers(teachers);
  }
  static _initializeStories(AppDatabase database) async {
    final jsonRaw = await rootBundle.loadString('assets/data/stories.json');
    final List<dynamic> jsonList = json.decode(jsonRaw);
    final stories = jsonList.map((j) => Story.fromJson(j)).toList();
    for (Story story in stories){
      await database.storyDao.addStory(story);
    }
  }
  static _initializeQuizzes(AppDatabase database) async {
    final jsonRaw = await rootBundle.loadString('assets/data/quizzes.json');
    final List<dynamic> jsonList = json.decode(jsonRaw);
    final quizzes = jsonList.map((j) => StoryQuiz.fromJson(j)).toList();
    for (StoryQuiz quiz in quizzes) {
      await database.quizDao.uploadQuiz(quiz);
    }
  }
  static _initializeQuestions(AppDatabase database) async {
    final jsonRaw = await rootBundle.loadString('assets/data/questions.json');
    final List<dynamic> jsonList = json.decode(jsonRaw);
    final questions = jsonList.map((j) => Question.fromJson(j)).toList();
    for (Question question in questions) {
      await database.questionDao.addQuestion(question);
    } 
  }
  static _initializeAnswers(AppDatabase database) async {
    final jsonRaw = await rootBundle.loadString('assets/data/answers.json');
    final List<dynamic> jsonList = json.decode(jsonRaw);
    final answers = jsonList.map((j) => Answer.fromJson(j)).toList();
    for (Answer answer in answers) {
      await database.answerDao.addAnswer(answer);
    }
  }
  static _initializeSections(AppDatabase database) async {
    final jsonRaw = await rootBundle.loadString('assets/data/sections.json');
    final List<dynamic> jsonList = json.decode(jsonRaw);
    final sections = jsonList.map((j) => StorySection.fromJson(j)).toList();
    for (StorySection section in sections) {
      await database.sectionDao.addSection(section);
    }
  }
}