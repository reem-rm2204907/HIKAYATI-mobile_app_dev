import 'package:flutter_riverpod/legacy.dart';
import 'package:hikayati/features/teacher/domain/entities/teacher.dart';

final currentLoggedTeacherProvider= StateProvider<Teacher?>((ref) => null);