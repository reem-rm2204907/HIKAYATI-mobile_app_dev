
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:hikayati/core/data/databases/app_database.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

class DatabaseInit {
  static Future<void> initializeDb(AppDatabase database) async {
    final teachers = await database.teacherDao.getTeachers();
    if (teachers.isNotEmpty){
      return; // already initialized
    }

    await _initializeTeachers(database);
  }

  static _initializeTeachers(AppDatabase database) async {

    final jsonRaw = await rootBundle.loadString('assets/data/teachers.json');
    final List<dynamic> jsonList = json.decode(jsonRaw);
    final teachers = jsonList.map((jsonEl) => Teacher.fromJson(jsonEl)).toList();
    await database.teacherDao.insertTeachers(teachers);
    
  }
}