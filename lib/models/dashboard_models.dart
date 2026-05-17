import 'package:flutter/material.dart';


class StudentProfile{
  final String name;
  final String className;
  final String section;
  final String rollNumber;

  const StudentProfile({
    required this.name,
    required this.className,
    required this.section,
    required this.rollNumber,
});
}

class DashboardStats{
  final String title;
  final String value;
  final String footer;
  final IconData icon;
  final Color color;

  const DashboardStats({
    required this.title,
    required this.value,
    required this.footer,
    required this.icon,
    required this.color,
});
}

class ScheduleItem{
  final String time;
  final String subject;
  final String topic;
  final String tag;
  final IconData tagIcon;
  final Color color;

  const ScheduleItem({
    required this.time,
    required this.subject,
    required this.topic,
    required this.tag,
    required this.tagIcon,
    required this.color,
});
}

class DashboardActionCard{
  final String title;
  final String subtitle;
  final String body;
  final String score;
  final IconData icon;
  final List<Color> gradient;

  const DashboardActionCard({
    required this.title,
    required this.subtitle,
    required this.body,
    required this.score,
    required this.icon,
    required this.gradient,
});
}