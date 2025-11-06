import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hikayati/core/data/databases/database_provider.dart';
import 'package:hikayati/core/data/databases/database_seeder.dart';
import 'package:hikayati/core/navigation/app_router.dart'; 

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

   // Create a ProviderContainer to access providers during initialization
  final container = ProviderContainer();

  try {
    // Get the database instance
    final database = await container.read(databaseProvider.future);

    // Seed the database (will only seed if empty)
    //await DatabaseSeeder.seedDatabase(database);

    debugPrint('Database initialized and seeded successfully');
  } catch (e) {
    debugPrint('Error initializing database: $e');
  }

  // Run the app with the provider container
  runApp(UncontrolledProviderScope(container: container, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "Hikayati App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true
      ),
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}