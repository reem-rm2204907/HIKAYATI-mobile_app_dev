// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  TeacherDao? _teacherDaoInstance;

  StoryDao? _categoryDaoInstance;

  QuizDao? _storyDaoInstance;

  LearnerDao? _learnerDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `stories` (`storyId` INTEGER PRIMARY KEY AUTOINCREMENT, `title` TEXT NOT NULL, `author` TEXT NOT NULL, `language` TEXT NOT NULL, `level` TEXT NOT NULL, `keywords` TEXT NOT NULL, `numberOfPages` INTEGER NOT NULL, `publishedYear` INTEGER NOT NULL, `isPublished` INTEGER NOT NULL, FOREIGN KEY (`quizId`) REFERENCES `StoryQuiz` (`storyId`) ON UPDATE NO ACTION ON DELETE NO ACTION, FOREIGN KEY (`id`) REFERENCES `teachers` (`storyId`) ON UPDATE NO ACTION ON DELETE NO ACTION)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `StoryQuiz` (`quizId` TEXT PRIMARY KEY AUTOINCREMENT NOT NULL, `title` TEXT NOT NULL, `storyId` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `teachers` (`id` TEXT PRIMARY KEY AUTOINCREMENT NOT NULL, `name` TEXT NOT NULL, `email` TEXT NOT NULL, `department` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `learners` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `name` TEXT NOT NULL, `email` TEXT NOT NULL, `password` TEXT NOT NULL)');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  TeacherDao get teacherDao {
    return _teacherDaoInstance ??= _$TeacherDao(database, changeListener);
  }

  @override
  StoryDao get categoryDao {
    return _categoryDaoInstance ??= _$StoryDao(database, changeListener);
  }

  @override
  QuizDao get storyDao {
    return _storyDaoInstance ??= _$QuizDao(database, changeListener);
  }

  @override
  LearnerDao get learnerDao {
    return _learnerDaoInstance ??= _$LearnerDao(database, changeListener);
  }
}

class _$TeacherDao extends TeacherDao {
  _$TeacherDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database, changeListener),
        _teacherInsertionAdapter = InsertionAdapter(
            database,
            'teachers',
            (Teacher item) => <String, Object?>{
                  'id': item.id,
                  'name': item.name,
                  'email': item.email,
                  'department': item.department
                },
            changeListener),
        _teacherUpdateAdapter = UpdateAdapter(
            database,
            'teachers',
            ['id'],
            (Teacher item) => <String, Object?>{
                  'id': item.id,
                  'name': item.name,
                  'email': item.email,
                  'department': item.department
                },
            changeListener),
        _teacherDeletionAdapter = DeletionAdapter(
            database,
            'teachers',
            ['id'],
            (Teacher item) => <String, Object?>{
                  'id': item.id,
                  'name': item.name,
                  'email': item.email,
                  'department': item.department
                },
            changeListener);

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Teacher> _teacherInsertionAdapter;

  final UpdateAdapter<Teacher> _teacherUpdateAdapter;

  final DeletionAdapter<Teacher> _teacherDeletionAdapter;

  @override
  Stream<List<Teacher>> getTeachers() {
    return _queryAdapter.queryListStream('SELECT * FROM teachers',
        mapper: (Map<String, Object?> row) => Teacher(
            department: row['department'] as String,
            name: row['name'] as String,
            id: row['id'] as String,
            email: row['email'] as String),
        queryableName: 'teachers',
        isView: false);
  }

  @override
  Future<Teacher?> getTeacherById(int id) async {
    return _queryAdapter.query('SELECT * FROM teachers WHERE id=?1',
        mapper: (Map<String, Object?> row) => Teacher(
            department: row['department'] as String,
            name: row['name'] as String,
            id: row['id'] as String,
            email: row['email'] as String),
        arguments: [id]);
  }

  @override
  Future<void> addTeacher(Teacher teacher) async {
    await _teacherInsertionAdapter.insert(teacher, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateTeacher(Teacher teacher) async {
    await _teacherUpdateAdapter.update(teacher, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteTeacher(Teacher teacher) async {
    await _teacherDeletionAdapter.delete(teacher);
  }
}

class _$StoryDao extends StoryDao {
  _$StoryDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database, changeListener),
        _storyInsertionAdapter = InsertionAdapter(
            database,
            'stories',
            (Story item) => <String, Object?>{
                  'storyId': item.storyId,
                  'title': item.title,
                  'author': item.author,
                  'language': item.language,
                  'level': item.level,
                  'keywords': item.keywords,
                  'numberOfPages': item.numberOfPages,
                  'publishedYear': item.publishedYear,
                  'isPublished': item.isPublished ? 1 : 0
                },
            changeListener),
        _storyUpdateAdapter = UpdateAdapter(
            database,
            'stories',
            ['storyId'],
            (Story item) => <String, Object?>{
                  'storyId': item.storyId,
                  'title': item.title,
                  'author': item.author,
                  'language': item.language,
                  'level': item.level,
                  'keywords': item.keywords,
                  'numberOfPages': item.numberOfPages,
                  'publishedYear': item.publishedYear,
                  'isPublished': item.isPublished ? 1 : 0
                },
            changeListener),
        _storyDeletionAdapter = DeletionAdapter(
            database,
            'stories',
            ['storyId'],
            (Story item) => <String, Object?>{
                  'storyId': item.storyId,
                  'title': item.title,
                  'author': item.author,
                  'language': item.language,
                  'level': item.level,
                  'keywords': item.keywords,
                  'numberOfPages': item.numberOfPages,
                  'publishedYear': item.publishedYear,
                  'isPublished': item.isPublished ? 1 : 0
                },
            changeListener);

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Story> _storyInsertionAdapter;

  final UpdateAdapter<Story> _storyUpdateAdapter;

  final DeletionAdapter<Story> _storyDeletionAdapter;

  @override
  Stream<List<Story>> getStories() {
    return _queryAdapter.queryListStream('SELECT * FROM stories',
        mapper: (Map<String, Object?> row) => Story(
            storyId: row['storyId'] as int?,
            isPublished: (row['isPublished'] as int) != 0,
            numberOfPages: row['numberOfPages'] as int,
            publishedYear: row['publishedYear'] as int,
            title: row['title'] as String,
            author: row['author'] as String,
            language: row['language'] as String,
            level: row['level'] as String,
            keywords: row['keywords'] as String),
        queryableName: 'stories',
        isView: false);
  }

  @override
  Future<Story?> getStoryById(int id) async {
    return _queryAdapter.query('SELECT * FROM stories WHERE storyId =?1',
        mapper: (Map<String, Object?> row) => Story(
            storyId: row['storyId'] as int?,
            isPublished: (row['isPublished'] as int) != 0,
            numberOfPages: row['numberOfPages'] as int,
            publishedYear: row['publishedYear'] as int,
            title: row['title'] as String,
            author: row['author'] as String,
            language: row['language'] as String,
            level: row['level'] as String,
            keywords: row['keywords'] as String),
        arguments: [id]);
  }

  @override
  Future<List<Story>> getStoriesByLevel(String level) async {
    return _queryAdapter.queryList('SELECT * FROM stories WHERE level=?1',
        mapper: (Map<String, Object?> row) => Story(
            storyId: row['storyId'] as int?,
            isPublished: (row['isPublished'] as int) != 0,
            numberOfPages: row['numberOfPages'] as int,
            publishedYear: row['publishedYear'] as int,
            title: row['title'] as String,
            author: row['author'] as String,
            language: row['language'] as String,
            level: row['level'] as String,
            keywords: row['keywords'] as String),
        arguments: [level]);
  }

  @override
  Future<List<Story>> getPublishedStories() async {
    return _queryAdapter.queryList('SELECT * FROM stories WHERE isPublised=1',
        mapper: (Map<String, Object?> row) => Story(
            storyId: row['storyId'] as int?,
            isPublished: (row['isPublished'] as int) != 0,
            numberOfPages: row['numberOfPages'] as int,
            publishedYear: row['publishedYear'] as int,
            title: row['title'] as String,
            author: row['author'] as String,
            language: row['language'] as String,
            level: row['level'] as String,
            keywords: row['keywords'] as String));
  }

  @override
  Future<List<Story>> getStoriesByLanguage(String language) async {
    return _queryAdapter.queryList('SELECT * FROM stories WHERE language=?1',
        mapper: (Map<String, Object?> row) => Story(
            storyId: row['storyId'] as int?,
            isPublished: (row['isPublished'] as int) != 0,
            numberOfPages: row['numberOfPages'] as int,
            publishedYear: row['publishedYear'] as int,
            title: row['title'] as String,
            author: row['author'] as String,
            language: row['language'] as String,
            level: row['level'] as String,
            keywords: row['keywords'] as String),
        arguments: [language]);
  }

  @override
  Future<List<Story>> getStoriesByTitle(String title) async {
    return _queryAdapter.queryList('SELECT * FROM stories WHERE title=?1',
        mapper: (Map<String, Object?> row) => Story(
            storyId: row['storyId'] as int?,
            isPublished: (row['isPublished'] as int) != 0,
            numberOfPages: row['numberOfPages'] as int,
            publishedYear: row['publishedYear'] as int,
            title: row['title'] as String,
            author: row['author'] as String,
            language: row['language'] as String,
            level: row['level'] as String,
            keywords: row['keywords'] as String),
        arguments: [title]);
  }

  @override
  Future<void> addStory(Story story) async {
    await _storyInsertionAdapter.insert(story, OnConflictStrategy.abort);
  }

  @override
  Future<void> saveStory(Story story) async {
    await _storyUpdateAdapter.update(story, OnConflictStrategy.abort);
  }

  @override
  Future<void> editStory(Story story) async {
    await _storyUpdateAdapter.update(story, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteStory(Story story) async {
    await _storyDeletionAdapter.delete(story);
  }
}

class _$QuizDao extends QuizDao {
  _$QuizDao(
    this.database,
    this.changeListener,
  )   : _storyQuizInsertionAdapter = InsertionAdapter(
            database,
            'StoryQuiz',
            (StoryQuiz item) => <String, Object?>{
                  'quizId': item.quizId,
                  'title': item.title,
                  'storyId': item.storyId
                }),
        _storyQuizUpdateAdapter = UpdateAdapter(
            database,
            'StoryQuiz',
            ['quizId'],
            (StoryQuiz item) => <String, Object?>{
                  'quizId': item.quizId,
                  'title': item.title,
                  'storyId': item.storyId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final InsertionAdapter<StoryQuiz> _storyQuizInsertionAdapter;

  final UpdateAdapter<StoryQuiz> _storyQuizUpdateAdapter;

  @override
  Future<void> addQuestion(StoryQuiz quiz) async {
    await _storyQuizInsertionAdapter.insert(quiz, OnConflictStrategy.abort);
  }

  @override
  Future<void> uploadQuiz(StoryQuiz quiz) async {
    await _storyQuizInsertionAdapter.insert(quiz, OnConflictStrategy.abort);
  }

  @override
  Future<void> editQuiz(StoryQuiz quiz) async {
    await _storyQuizUpdateAdapter.update(quiz, OnConflictStrategy.abort);
  }

  @override
  Future<void> saveQuiz(StoryQuiz quiz) async {
    await _storyQuizUpdateAdapter.update(quiz, OnConflictStrategy.abort);
  }
}

class _$LearnerDao extends LearnerDao {
  _$LearnerDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database, changeListener),
        _learnerInsertionAdapter = InsertionAdapter(
            database,
            'learners',
            (Learner item) => <String, Object?>{
                  'id': item.id,
                  'name': item.name,
                  'email': item.email,
                  'password': item.password
                },
            changeListener),
        _learnerUpdateAdapter = UpdateAdapter(
            database,
            'learners',
            ['id'],
            (Learner item) => <String, Object?>{
                  'id': item.id,
                  'name': item.name,
                  'email': item.email,
                  'password': item.password
                },
            changeListener),
        _learnerDeletionAdapter = DeletionAdapter(
            database,
            'learners',
            ['id'],
            (Learner item) => <String, Object?>{
                  'id': item.id,
                  'name': item.name,
                  'email': item.email,
                  'password': item.password
                },
            changeListener);

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Learner> _learnerInsertionAdapter;

  final UpdateAdapter<Learner> _learnerUpdateAdapter;

  final DeletionAdapter<Learner> _learnerDeletionAdapter;

  @override
  Stream<List<Learner>> observeLearners() {
    return _queryAdapter.queryListStream('SELECT * FROM learners',
        mapper: (Map<String, Object?> row) => Learner(
            name: row['name'] as String,
            email: row['email'] as String,
            password: row['password'] as String),
        queryableName: 'learners',
        isView: false);
  }

  @override
  Future<Learner?> getLearnerById(int id) async {
    return _queryAdapter.query('SELECT * FROM learners WHERE id=?1',
        mapper: (Map<String, Object?> row) => Learner(
            name: row['name'] as String,
            email: row['email'] as String,
            password: row['password'] as String),
        arguments: [id]);
  }

  @override
  Future<void> addLearner(Learner learner) async {
    await _learnerInsertionAdapter.insert(learner, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateLearner(Learner learner) async {
    await _learnerUpdateAdapter.update(learner, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteLearner(Learner learner) async {
    await _learnerDeletionAdapter.delete(learner);
  }
}
