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

  StoryDao? _storyDaoInstance;

  QuizDao? _quizDaoInstance;

  QuestionDao? _questionDaoInstance;

  AnswerDao? _answerDaoInstance;

  SectionDao? _sectionDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 3,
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
            'CREATE TABLE IF NOT EXISTS `stories` (`storyId` INTEGER PRIMARY KEY AUTOINCREMENT, `title` TEXT NOT NULL, `author` TEXT NOT NULL, `language` TEXT NOT NULL, `level` TEXT NOT NULL, `keywords` TEXT NOT NULL, `numberOfPages` INTEGER NOT NULL, `publishedYear` INTEGER NOT NULL, `isPublished` INTEGER NOT NULL, `quizId` INTEGER, `teacherId` INTEGER NOT NULL, `imageUrl` TEXT, FOREIGN KEY (`quizId`) REFERENCES `StoryQuiz` (`quizId`) ON UPDATE NO ACTION ON DELETE NO ACTION, FOREIGN KEY (`teacherId`) REFERENCES `teachers` (`teacherId`) ON UPDATE NO ACTION ON DELETE NO ACTION)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `StoryQuiz` (`quizId` INTEGER PRIMARY KEY AUTOINCREMENT, `title` TEXT NOT NULL, `storyId` INTEGER NOT NULL, `numberOfQuestions` INTEGER NOT NULL, FOREIGN KEY (`storyId`) REFERENCES `stories` (`storyId`) ON UPDATE NO ACTION ON DELETE NO ACTION)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `teachers` (`teacherId` INTEGER PRIMARY KEY AUTOINCREMENT, `name` TEXT NOT NULL, `email` TEXT NOT NULL, `department` TEXT NOT NULL, `password` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `questions` (`questionId` INTEGER PRIMARY KEY AUTOINCREMENT, `quizId` INTEGER NOT NULL, `questionStatement` TEXT NOT NULL, FOREIGN KEY (`quizId`) REFERENCES `StoryQuiz` (`quizId`) ON UPDATE NO ACTION ON DELETE NO ACTION)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Answers` (`answerId` INTEGER PRIMARY KEY AUTOINCREMENT, `questionId` INTEGER NOT NULL, `answerText` TEXT NOT NULL, `isCorrectOption` INTEGER NOT NULL, FOREIGN KEY (`questionId`) REFERENCES `questions` (`questionId`) ON UPDATE NO ACTION ON DELETE NO ACTION)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `storySections` (`sectionId` INTEGER PRIMARY KEY AUTOINCREMENT, `storyId` INTEGER NOT NULL, `imageUrl` TEXT, `text` TEXT NOT NULL, FOREIGN KEY (`storyId`) REFERENCES `stories` (`storyId`) ON UPDATE NO ACTION ON DELETE NO ACTION)');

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
  StoryDao get storyDao {
    return _storyDaoInstance ??= _$StoryDao(database, changeListener);
  }

  @override
  QuizDao get quizDao {
    return _quizDaoInstance ??= _$QuizDao(database, changeListener);
  }

  @override
  QuestionDao get questionDao {
    return _questionDaoInstance ??= _$QuestionDao(database, changeListener);
  }

  @override
  AnswerDao get answerDao {
    return _answerDaoInstance ??= _$AnswerDao(database, changeListener);
  }

  @override
  SectionDao get sectionDao {
    return _sectionDaoInstance ??= _$SectionDao(database, changeListener);
  }
}

class _$TeacherDao extends TeacherDao {
  _$TeacherDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _teacherInsertionAdapter = InsertionAdapter(
            database,
            'teachers',
            (Teacher item) => <String, Object?>{
                  'teacherId': item.teacherId,
                  'name': item.name,
                  'email': item.email,
                  'department': item.department,
                  'password': item.password
                }),
        _teacherUpdateAdapter = UpdateAdapter(
            database,
            'teachers',
            ['teacherId'],
            (Teacher item) => <String, Object?>{
                  'teacherId': item.teacherId,
                  'name': item.name,
                  'email': item.email,
                  'department': item.department,
                  'password': item.password
                }),
        _teacherDeletionAdapter = DeletionAdapter(
            database,
            'teachers',
            ['teacherId'],
            (Teacher item) => <String, Object?>{
                  'teacherId': item.teacherId,
                  'name': item.name,
                  'email': item.email,
                  'department': item.department,
                  'password': item.password
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Teacher> _teacherInsertionAdapter;

  final UpdateAdapter<Teacher> _teacherUpdateAdapter;

  final DeletionAdapter<Teacher> _teacherDeletionAdapter;

  @override
  Future<List<Teacher>> getTeachers() async {
    return _queryAdapter.queryList('SELECT * FROM teachers',
        mapper: (Map<String, Object?> row) => Teacher(
            department: row['department'] as String,
            name: row['name'] as String,
            email: row['email'] as String,
            teacherId: row['teacherId'] as int?,
            password: row['password'] as String));
  }

  @override
  Future<Teacher?> getTeacherById(int teacherId) async {
    return _queryAdapter.query('SELECT * FROM teachers WHERE teacherId=?1',
        mapper: (Map<String, Object?> row) => Teacher(
            department: row['department'] as String,
            name: row['name'] as String,
            email: row['email'] as String,
            teacherId: row['teacherId'] as int?,
            password: row['password'] as String),
        arguments: [teacherId]);
  }

  @override
  Future<Teacher?> getTeacherByEmail(String email) async {
    return _queryAdapter.query('SELECT * FROM teachers WHERE email=?1',
        mapper: (Map<String, Object?> row) => Teacher(
            department: row['department'] as String,
            name: row['name'] as String,
            email: row['email'] as String,
            teacherId: row['teacherId'] as int?,
            password: row['password'] as String),
        arguments: [email]);
  }

  @override
  Future<void> addTeacher(Teacher teacher) async {
    await _teacherInsertionAdapter.insert(teacher, OnConflictStrategy.abort);
  }

  @override
  Future<void> insertTeachers(List<Teacher> teachers) async {
    await _teacherInsertionAdapter.insertList(
        teachers, OnConflictStrategy.replace);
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
  )   : _queryAdapter = QueryAdapter(database),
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
                  'isPublished': item.isPublished ? 1 : 0,
                  'quizId': item.quizId,
                  'teacherId': item.teacherId,
                  'imageUrl': item.imageUrl
                }),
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
                  'isPublished': item.isPublished ? 1 : 0,
                  'quizId': item.quizId,
                  'teacherId': item.teacherId,
                  'imageUrl': item.imageUrl
                }),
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
                  'isPublished': item.isPublished ? 1 : 0,
                  'quizId': item.quizId,
                  'teacherId': item.teacherId,
                  'imageUrl': item.imageUrl
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Story> _storyInsertionAdapter;

  final UpdateAdapter<Story> _storyUpdateAdapter;

  final DeletionAdapter<Story> _storyDeletionAdapter;

  @override
  Future<List<Story>> getStories() async {
    return _queryAdapter.queryList('SELECT * FROM stories',
        mapper: (Map<String, Object?> row) => Story(
            storyId: row['storyId'] as int?,
            quizId: row['quizId'] as int?,
            teacherId: row['teacherId'] as int,
            imageUrl: row['imageUrl'] as String?,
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
  Future<Story?> getStoryById(int id) async {
    return _queryAdapter.query('SELECT * FROM stories WHERE storyId =?1',
        mapper: (Map<String, Object?> row) => Story(
            storyId: row['storyId'] as int?,
            quizId: row['quizId'] as int?,
            teacherId: row['teacherId'] as int,
            imageUrl: row['imageUrl'] as String?,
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
            quizId: row['quizId'] as int?,
            teacherId: row['teacherId'] as int,
            imageUrl: row['imageUrl'] as String?,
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
    return _queryAdapter.queryList('SELECT * FROM stories WHERE isPublished=1',
        mapper: (Map<String, Object?> row) => Story(
            storyId: row['storyId'] as int?,
            quizId: row['quizId'] as int?,
            teacherId: row['teacherId'] as int,
            imageUrl: row['imageUrl'] as String?,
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
            quizId: row['quizId'] as int?,
            teacherId: row['teacherId'] as int,
            imageUrl: row['imageUrl'] as String?,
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
            quizId: row['quizId'] as int?,
            teacherId: row['teacherId'] as int,
            imageUrl: row['imageUrl'] as String?,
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
  Future<void> publishStory(int id) async {
    await _queryAdapter.queryNoReturn(
        'UPDATE stories SET isPublished=1 WHERE storyId=?1',
        arguments: [id]);
  }

  @override
  Future<void> attachQuizToStory(
    int quizId,
    int storyId,
  ) async {
    await _queryAdapter.queryNoReturn(
        'UPDATE stories SET quizId=?1 WHERE storyId=?2',
        arguments: [quizId, storyId]);
  }

  @override
  Future<void> addStory(Story story) async {
    await _storyInsertionAdapter.insert(story, OnConflictStrategy.abort);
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
  )   : _queryAdapter = QueryAdapter(database),
        _storyQuizInsertionAdapter = InsertionAdapter(
            database,
            'StoryQuiz',
            (StoryQuiz item) => <String, Object?>{
                  'quizId': item.quizId,
                  'title': item.title,
                  'storyId': item.storyId,
                  'numberOfQuestions': item.numberOfQuestions
                }),
        _storyQuizUpdateAdapter = UpdateAdapter(
            database,
            'StoryQuiz',
            ['quizId'],
            (StoryQuiz item) => <String, Object?>{
                  'quizId': item.quizId,
                  'title': item.title,
                  'storyId': item.storyId,
                  'numberOfQuestions': item.numberOfQuestions
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<StoryQuiz> _storyQuizInsertionAdapter;

  final UpdateAdapter<StoryQuiz> _storyQuizUpdateAdapter;

  @override
  Future<List<StoryQuiz>> getQuizes() async {
    return _queryAdapter.queryList('SELECT * FROM StoryQuiz',
        mapper: (Map<String, Object?> row) => StoryQuiz(
            quizId: row['quizId'] as int?,
            storyId: row['storyId'] as int,
            title: row['title'] as String,
            numberOfQuestions: row['numberOfQuestions'] as int));
  }

  @override
  Future<StoryQuiz?> getQuizById(int quizId) async {
    return _queryAdapter.query('SELECT * FROM StoryQuiz WHERE quizId = ?1',
        mapper: (Map<String, Object?> row) => StoryQuiz(
            quizId: row['quizId'] as int?,
            storyId: row['storyId'] as int,
            title: row['title'] as String,
            numberOfQuestions: row['numberOfQuestions'] as int),
        arguments: [quizId]);
  }

  @override
  Future<void> uploadQuiz(StoryQuiz quiz) async {
    await _storyQuizInsertionAdapter.insert(quiz, OnConflictStrategy.abort);
  }

  @override
  Future<void> saveQuiz(StoryQuiz quiz) async {
    await _storyQuizUpdateAdapter.update(quiz, OnConflictStrategy.abort);
  }

  @override
  Future<void> editQuiz(StoryQuiz quiz) async {
    await _storyQuizUpdateAdapter.update(quiz, OnConflictStrategy.abort);
  }
}

class _$QuestionDao extends QuestionDao {
  _$QuestionDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _questionInsertionAdapter = InsertionAdapter(
            database,
            'questions',
            (Question item) => <String, Object?>{
                  'questionId': item.questionId,
                  'quizId': item.quizId,
                  'questionStatement': item.questionStatement
                }),
        _questionUpdateAdapter = UpdateAdapter(
            database,
            'questions',
            ['questionId'],
            (Question item) => <String, Object?>{
                  'questionId': item.questionId,
                  'quizId': item.quizId,
                  'questionStatement': item.questionStatement
                }),
        _questionDeletionAdapter = DeletionAdapter(
            database,
            'questions',
            ['questionId'],
            (Question item) => <String, Object?>{
                  'questionId': item.questionId,
                  'quizId': item.quizId,
                  'questionStatement': item.questionStatement
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Question> _questionInsertionAdapter;

  final UpdateAdapter<Question> _questionUpdateAdapter;

  final DeletionAdapter<Question> _questionDeletionAdapter;

  @override
  Future<List<Question>> getQuestions() async {
    return _queryAdapter.queryList('SELECT * FROM questions',
        mapper: (Map<String, Object?> row) => Question(
            questionId: row['questionId'] as int?,
            quizId: row['quizId'] as int,
            questionStatement: row['questionStatement'] as String));
  }

  @override
  Future<Question?> getQuestionById(int questionId) async {
    return _queryAdapter.query('SELECT * FROM questions WHERE questionId=?1',
        mapper: (Map<String, Object?> row) => Question(
            questionId: row['questionId'] as int?,
            quizId: row['quizId'] as int,
            questionStatement: row['questionStatement'] as String),
        arguments: [questionId]);
  }

  @override
  Future<List<Question>> getQuestionsForQuiz(int quizId) async {
    return _queryAdapter.queryList('SELECT * FROM questions WHERE quizId=?1',
        mapper: (Map<String, Object?> row) => Question(
            questionId: row['questionId'] as int?,
            quizId: row['quizId'] as int,
            questionStatement: row['questionStatement'] as String),
        arguments: [quizId]);
  }

  @override
  Future<void> addQuestion(Question question) async {
    await _questionInsertionAdapter.insert(question, OnConflictStrategy.abort);
  }

  @override
  Future<void> editQuestion(Question question) async {
    await _questionUpdateAdapter.update(question, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteQuestion(Question question) async {
    await _questionDeletionAdapter.delete(question);
  }
}

class _$AnswerDao extends AnswerDao {
  _$AnswerDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _answerInsertionAdapter = InsertionAdapter(
            database,
            'Answers',
            (Answer item) => <String, Object?>{
                  'answerId': item.answerId,
                  'questionId': item.questionId,
                  'answerText': item.answerText,
                  'isCorrectOption': item.isCorrectOption ? 1 : 0
                }),
        _answerUpdateAdapter = UpdateAdapter(
            database,
            'Answers',
            ['answerId'],
            (Answer item) => <String, Object?>{
                  'answerId': item.answerId,
                  'questionId': item.questionId,
                  'answerText': item.answerText,
                  'isCorrectOption': item.isCorrectOption ? 1 : 0
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Answer> _answerInsertionAdapter;

  final UpdateAdapter<Answer> _answerUpdateAdapter;

  @override
  Future<Answer?> getCorrectAnsIndex(int questionId) async {
    return _queryAdapter.query(
        'SELECT * FROM Answers WHERE questionId = ?1 AND isCorrectOption = 1',
        mapper: (Map<String, Object?> row) => Answer(
            answerId: row['answerId'] as int?,
            questionId: row['questionId'] as int,
            answerText: row['answerText'] as String,
            isCorrectOption: (row['isCorrectOption'] as int) != 0),
        arguments: [questionId]);
  }

  @override
  Future<List<Answer>> getAnswersForQuestion(int questionId) async {
    return _queryAdapter.queryList(
        'SELECT * FROM Answers WHERE questionId = ?1',
        mapper: (Map<String, Object?> row) => Answer(
            answerId: row['answerId'] as int?,
            questionId: row['questionId'] as int,
            answerText: row['answerText'] as String,
            isCorrectOption: (row['isCorrectOption'] as int) != 0),
        arguments: [questionId]);
  }

  @override
  Future<void> addAnswer(Answer answer) async {
    await _answerInsertionAdapter.insert(answer, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateAnswer(Answer answer) async {
    await _answerUpdateAdapter.update(answer, OnConflictStrategy.abort);
  }
}

class _$SectionDao extends SectionDao {
  _$SectionDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _storySectionInsertionAdapter = InsertionAdapter(
            database,
            'storySections',
            (StorySection item) => <String, Object?>{
                  'sectionId': item.sectionId,
                  'storyId': item.storyId,
                  'imageUrl': item.imageUrl,
                  'text': item.text
                }),
        _storySectionUpdateAdapter = UpdateAdapter(
            database,
            'storySections',
            ['sectionId'],
            (StorySection item) => <String, Object?>{
                  'sectionId': item.sectionId,
                  'storyId': item.storyId,
                  'imageUrl': item.imageUrl,
                  'text': item.text
                }),
        _storySectionDeletionAdapter = DeletionAdapter(
            database,
            'storySections',
            ['sectionId'],
            (StorySection item) => <String, Object?>{
                  'sectionId': item.sectionId,
                  'storyId': item.storyId,
                  'imageUrl': item.imageUrl,
                  'text': item.text
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<StorySection> _storySectionInsertionAdapter;

  final UpdateAdapter<StorySection> _storySectionUpdateAdapter;

  final DeletionAdapter<StorySection> _storySectionDeletionAdapter;

  @override
  Future<List<StorySection>> getSectionsByStoryId(int storyId) async {
    return _queryAdapter.queryList(
        'SELECT * FROM storySections WHERE storyId = ?1',
        mapper: (Map<String, Object?> row) => StorySection(
            sectionId: row['sectionId'] as int?,
            storyId: row['storyId'] as int,
            imageUrl: row['imageUrl'] as String?,
            text: row['text'] as String),
        arguments: [storyId]);
  }

  @override
  Future<void> addSection(StorySection section) async {
    await _storySectionInsertionAdapter.insert(
        section, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateSection(StorySection section) async {
    await _storySectionUpdateAdapter.update(section, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteSection(StorySection section) async {
    await _storySectionDeletionAdapter.delete(section);
  }
}
