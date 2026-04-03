import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../core/constants.dart';

class AppDatabase {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, AppConstants.dbName);

    return openDatabase(
      path,
      version: AppConstants.dbVersion,
      onCreate: _onCreate,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE focus_sessions (
        id TEXT PRIMARY KEY,
        startTime INTEGER NOT NULL,
        endTime INTEGER,
        targetMinutes INTEGER NOT NULL,
        completed INTEGER NOT NULL DEFAULT 0,
        earlyExit INTEGER NOT NULL DEFAULT 0,
        deepFocus INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE schedule_blocks (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        startHour INTEGER NOT NULL,
        startMinute INTEGER NOT NULL,
        endHour INTEGER NOT NULL,
        endMinute INTEGER NOT NULL,
        daysOfWeek TEXT NOT NULL,
        isActive INTEGER NOT NULL DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_sessions_start ON focus_sessions(startTime)
    ''');
  }

  /// For testing: allows injecting a database instance.
  static void setDatabase(Database db) {
    _database = db;
  }

  static Future<void> close() async {
    await _database?.close();
    _database = null;
  }

  static Future<Map<String, dynamic>> exportAllData() async {
    final db = await database;
    final sessions = await db.query('focus_sessions', orderBy: 'startTime ASC');
    final schedules = await db.query('schedule_blocks');
    return {
      'version': 1,
      'exportDate': DateTime.now().toIso8601String(),
      'focus_sessions': sessions,
      'schedule_blocks': schedules,
    };
  }

  static Future<void> importAllData(Map<String, dynamic> data) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete('focus_sessions');
      await txn.delete('schedule_blocks');
      final sessions = data['focus_sessions'] as List<dynamic>? ?? [];
      for (final session in sessions) {
        await txn.insert('focus_sessions', Map<String, dynamic>.from(session as Map));
      }
      final schedules = data['schedule_blocks'] as List<dynamic>? ?? [];
      for (final schedule in schedules) {
        await txn.insert('schedule_blocks', Map<String, dynamic>.from(schedule as Map));
      }
    });
  }

  static Future<void> deleteAllData() async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete('focus_sessions');
      await txn.delete('schedule_blocks');
    });
  }
}
