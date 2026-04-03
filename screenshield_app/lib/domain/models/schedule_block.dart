import 'package:flutter/material.dart';

class ScheduleBlock {
  final String id;
  final String name;
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final List<int> daysOfWeek; // 1=Mon, 7=Sun
  final bool isActive;

  const ScheduleBlock({
    required this.id,
    required this.name,
    required this.startTime,
    required this.endTime,
    required this.daysOfWeek,
    this.isActive = true,
  });

  bool get isCurrentlyActive {
    final now = DateTime.now();
    final currentDay = now.weekday; // 1=Mon, 7=Sun
    if (!daysOfWeek.contains(currentDay)) return false;
    if (!isActive) return false;

    final nowMinutes = now.hour * 60 + now.minute;
    final startMinutes = startTime.hour * 60 + startTime.minute;
    final endMinutes = endTime.hour * 60 + endTime.minute;

    if (endMinutes > startMinutes) {
      return nowMinutes >= startMinutes && nowMinutes < endMinutes;
    } else {
      // Overnight schedule (e.g., 9PM - 7AM)
      return nowMinutes >= startMinutes || nowMinutes < endMinutes;
    }
  }

  String get timeRangeText {
    return '${_formatTime(startTime)} - ${_formatTime(endTime)}';
  }

  static String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  /// Returns true if this block overlaps with another block on any shared day.
  bool overlapsWith(ScheduleBlock other) {
    // Check if they share any days
    final sharedDays =
        daysOfWeek.where((d) => other.daysOfWeek.contains(d)).toList();
    if (sharedDays.isEmpty) return false;

    final startA = startTime.hour * 60 + startTime.minute;
    final endA = endTime.hour * 60 + endTime.minute;
    final startB = other.startTime.hour * 60 + other.startTime.minute;
    final endB = other.endTime.hour * 60 + other.endTime.minute;

    // Simple overlap check (both non-overnight)
    if (endA > startA && endB > startB) {
      return startA < endB && startB < endA;
    }

    // If either is overnight, there's likely an overlap
    // (simplified; full overnight overlap is complex)
    return true;
  }

  ScheduleBlock copyWith({
    String? id,
    String? name,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    List<int>? daysOfWeek,
    bool? isActive,
  }) {
    return ScheduleBlock(
      id: id ?? this.id,
      name: name ?? this.name,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      daysOfWeek: daysOfWeek ?? this.daysOfWeek,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'startHour': startTime.hour,
      'startMinute': startTime.minute,
      'endHour': endTime.hour,
      'endMinute': endTime.minute,
      'daysOfWeek': daysOfWeek.join(','),
      'isActive': isActive ? 1 : 0,
    };
  }

  factory ScheduleBlock.fromMap(Map<String, dynamic> map) {
    return ScheduleBlock(
      id: map['id'] as String,
      name: map['name'] as String,
      startTime: TimeOfDay(
        hour: map['startHour'] as int,
        minute: map['startMinute'] as int,
      ),
      endTime: TimeOfDay(
        hour: map['endHour'] as int,
        minute: map['endMinute'] as int,
      ),
      daysOfWeek: (map['daysOfWeek'] as String)
          .split(',')
          .map((e) => int.parse(e))
          .toList(),
      isActive: (map['isActive'] as int) == 1,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ScheduleBlock && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
