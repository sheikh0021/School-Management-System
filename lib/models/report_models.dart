import 'package:flutter/material.dart';

class ReportTermData {
  final String termLabel;
  final OverallPerformance overall;
  final List<SubjectReport> subjects;

  const ReportTermData({
    required this.termLabel,
    required this.overall,
    required this.subjects,
  });
}

class OverallPerformance {
  final double overallPercent;
  final String percentageLabel;
  final String percentageStatus;
  final String rankLabel;
  final String rankStatus;
  final String attendanceLabel;
  final String attendanceStatus;

  const OverallPerformance({
    required this.overallPercent,
    required this.percentageLabel,
    required this.percentageStatus,
    required this.rankLabel,
    required this.rankStatus,
    required this.attendanceLabel,
    required this.attendanceStatus,
  });
}

class SubjectReport {
  final String subjectName;
  final String grade;
  final int score;
  final int maxScore;
  final String statusLabel;
  final IconData icon;
  final Color color;

  const SubjectReport({
    required this.subjectName,
    required this.grade,
    required this.score,
    required this.maxScore,
    required this.statusLabel,
    required this.icon,
    required this.color,
  });

  double get progress => score / maxScore;
}

class ReportStudentSummary {
  final String name;
  final String className;
  final String section;
  final String rollNumber;

  const ReportStudentSummary({
    required this.name,
    required this.className,
    required this.section,
    required this.rollNumber,
  });
}
