import 'package:flutter/material.dart';
import 'package:school_management_system/screens/messages_screen.dart';
import 'package:school_management_system/screens/profile_screen.dart';
import 'package:school_management_system/screens/reports_screen.dart';

import '../models/dashboard_models.dart';
import '../widgets/dashboard_components.dart';

class DashboardScreen extends StatelessWidget {
  final String userName;

  const DashboardScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    final profile = StudentProfile(
      name: userName.isEmpty ? 'Aarav Sharma' : userName,
      className: 'Class 8',
      section: 'Section B',
      rollNumber: '23',
    );

    const stats = [
      DashboardStats(
        title: 'Attendance',
        value: '94%',
        footer: 'Excellent',
        icon: Icons.menu_book_rounded,
        color: DashboardColors.purple,
      ),
      DashboardStats(
        title: 'Average',
        value: '87%',
        footer: 'Above Class Avg',
        icon: Icons.query_stats_rounded,
        color: DashboardColors.green,
      ),
      DashboardStats(
        title: 'Rank',
        value: '5/45',
        footer: 'Top Performer',
        icon: Icons.emoji_events_rounded,
        color: DashboardColors.orange,
      ),
    ];

    const schedule = [
      ScheduleItem(
        time: '10:00 AM',
        subject: 'Mathematics',
        topic: 'Algebra - Linear Equations',
        tag: 'Live Class',
        tagIcon: Icons.videocam_rounded,
        color: DashboardColors.purple,
      ),
      ScheduleItem(
        time: '12:30 PM',
        subject: 'Science',
        topic: 'Chapter 6 - Human Body',
        tag: 'Classroom 204',
        tagIcon: Icons.location_on_rounded,
        color: DashboardColors.green,
      ),
      ScheduleItem(
        time: '02:15 PM',
        subject: 'English',
        topic: 'Literature - The Tempest',
        tag: 'Quiz',
        tagIcon: Icons.help_rounded,
        color: DashboardColors.orange,
      ),
    ];

    const actionCards = [
      DashboardActionCard(
        title: '📚 Homework',
        subtitle: '2 Pending',
        body: 'Mathematics\nWorksheet 12',
        score: '',
        icon: Icons.edit_note_rounded,
        gradient: [Color(0xFF1A164A), Color(0xFF3B237E), Color(0xFF7A3BFF)],
      ),
      DashboardActionCard(
        title: '📊 Recent Test',
        subtitle: 'Great Job!',
        body: 'Science Unit Test',
        score: '90/100',
        icon: Icons.emoji_events_rounded,
        gradient: [Color(0xFF0D47A1), Color(0xFF126BFF), Color(0xFF00A6FF)],
      ),
    ];

    return Scaffold(
      backgroundColor: DashboardColors.pageBg,
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.zero,
            children: [
              DashboardHeroHeader(profile: profile),
              Transform.translate(
                offset: const Offset(0, -18),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Column(
                    children: [
                      const MotivationBanner(),
                      const SizedBox(height: 22),
                      const StatSummaryGrid(stats: stats),
                      const SizedBox(height: 22),
                      const UpcomingScheduleCard(items: schedule),
                      const SizedBox(height: 22),
                      const DashboardActionCards(cards: actionCards),
                      const SizedBox(height: 22),
                      const PageDots(),
                      const SizedBox(height: 130),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: DashboardBottomNav(
              onProfileTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(),
                  ),
                );
              },
              onMessagesTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MessagesScreen(),
                  ),
                );
              },
              onReportsTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ReportsScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
