import '../../domain/models/schedule_block.dart';
import '../../domain/repositories/schedule_repository.dart';
import '../database/app_database.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  @override
  Future<void> insertSchedule(ScheduleBlock schedule) async {
    final db = await AppDatabase.database;
    await db.insert('schedule_blocks', schedule.toMap());
  }

  @override
  Future<void> updateSchedule(ScheduleBlock schedule) async {
    final db = await AppDatabase.database;
    await db.update(
      'schedule_blocks',
      schedule.toMap(),
      where: 'id = ?',
      whereArgs: [schedule.id],
    );
  }

  @override
  Future<ScheduleBlock?> getSchedule(String id) async {
    final db = await AppDatabase.database;
    final maps = await db.query(
      'schedule_blocks',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return ScheduleBlock.fromMap(maps.first);
  }

  @override
  Future<List<ScheduleBlock>> getAllSchedules() async {
    final db = await AppDatabase.database;
    final maps = await db.query('schedule_blocks');
    return maps.map((m) => ScheduleBlock.fromMap(m)).toList();
  }

  @override
  Future<void> deleteSchedule(String id) async {
    final db = await AppDatabase.database;
    await db.delete(
      'schedule_blocks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
