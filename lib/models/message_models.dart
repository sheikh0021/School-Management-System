import 'package:flutter/material.dart';

enum MessageCategory { all, unread, teachers, school, classRoom }

class MessageFilter {
  final String label;
  final MessageCategory category;

  const MessageFilter({required this.label, required this.category});
}

class SchoolMessage {
  final String title;
  final String preview;
  final String timeLabel;
  final String badgeLabel;
  final MessageCategory category;
  final IconData fallbackIcon;
  final Color accentColor;
  final int unreadCount;
  final bool isUnread;
  final bool isMuted;
  final bool showOnlineDot;

  const SchoolMessage({
    required this.title,
    required this.preview,
    required this.timeLabel,
    required this.badgeLabel,
    required this.category,
    required this.fallbackIcon,
    required this.accentColor,
    this.unreadCount = 0,
    this.isUnread = false,
    this.isMuted = false,
    this.showOnlineDot = false,
  });
}