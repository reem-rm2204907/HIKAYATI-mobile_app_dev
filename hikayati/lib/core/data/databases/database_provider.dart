
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/data/databases/app_database.dart';

final databaseProvider = FutureProvider<AppDatabase>((ref) async {
  return await $FloorAppDatabase
      .databaseBuilder('hikayati.db')
      .build();
});

