import 'package:equatable/equatable.dart';

class DashboardData extends Equatable {
  const DashboardData({
    required this.taskCount,
    required this.messageCount,
    required this.alertCount,
    required this.points,
    required this.activities,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      taskCount: json['task_count'] as int,
      messageCount: json['message_count'] as int,
      alertCount: json['alert_count'] as int,
      points: json['points'] as int,
      activities: (json['activities'] as List<dynamic>)
          .map((e) => Activity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  final int taskCount;
  final int messageCount;
  final int alertCount;
  final int points;
  final List<Activity> activities;

  @override
  List<Object?> get props =>
      [taskCount, messageCount, alertCount, points, activities];
}

class Activity extends Equatable {
  const Activity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.type,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      id: json['id'] as int,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      time: json['time'] as String,
      type: ActivityType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => ActivityType.info,
      ),
    );
  }

  final int id;
  final String title;
  final String subtitle;
  final String time;
  final ActivityType type;

  @override
  List<Object?> get props => [id, title, subtitle, time, type];
}

enum ActivityType { completed, message, alert, achievement, info }
