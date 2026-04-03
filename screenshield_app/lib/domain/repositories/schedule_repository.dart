import '../models/schedule_block.dart';

abstract class ScheduleRepository {
  Future<void> insertSchedule(ScheduleBlock schedule);
  Future<void> updateSchedule(ScheduleBlock schedule);
  Future<ScheduleBlock?> getSchedule(String id);
  Future<List<ScheduleBlock>> getAllSchedules();
  Future<void> deleteSchedule(String id);
}
