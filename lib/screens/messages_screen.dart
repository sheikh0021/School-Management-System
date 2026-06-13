import 'package:flutter/material.dart';
import 'package:school_management_system/screens/profile_screen.dart';
import 'package:school_management_system/screens/reports_screen.dart';

import '../models/message_models.dart';
import '../widgets/dashboard_components.dart';
import '../widgets/message_components.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  MessageCategory _selectedCategory = MessageCategory.all;

  static const _filters = [
    MessageFilter(label: 'All', category: MessageCategory.all),
    MessageFilter(label: 'Unread', category: MessageCategory.unread),
    MessageFilter(label: 'Teachers', category: MessageCategory.teachers),
    MessageFilter(label: 'School', category: MessageCategory.school),
    MessageFilter(label: 'Class', category: MessageCategory.classRoom),
  ];

  static const _messages = [
    SchoolMessage(
      title: 'School Announcement',
      preview:
          'Annual Sports Day will be held on 25th May 2025. All students are requested to...',
      timeLabel: '09:30 AM',
      badgeLabel: 'Official',
      category: MessageCategory.school,
      fallbackIcon: Icons.campaign_rounded,
      accentColor: DashboardColors.purple,
      unreadCount: 2,
      isUnread: true,
    ),
    SchoolMessage(
      title: 'Ms. Priya Sharma',
      preview: 'Hi Aarav, please submit your science project by Friday.',
      timeLabel: 'Yesterday',
      badgeLabel: 'Teacher',
      category: MessageCategory.teachers,
      fallbackIcon: Icons.person_rounded,
      accentColor: DashboardColors.green,
      unreadCount: 1,
      isUnread: true,
      showOnlineDot: true,
    ),
    SchoolMessage(
      title: 'Mr. Rajesh Verma',
      preview:
          'Great job in the mathematics test! Keep it up and maintain your progress.',
      timeLabel: 'Yesterday',
      badgeLabel: 'Teacher',
      category: MessageCategory.teachers,
      fallbackIcon: Icons.person_rounded,
      accentColor: DashboardColors.blue,
    ),
    SchoolMessage(
      title: 'Class 8 - Section B',
      preview: 'Reminder: Tomorrow is the class presentation. Be prepared!',
      timeLabel: 'May 11',
      badgeLabel: 'Group',
      category: MessageCategory.classRoom,
      fallbackIcon: Icons.groups_rounded,
      accentColor: DashboardColors.green,
      isMuted: true,
    ),
    SchoolMessage(
      title: 'Fee Department',
      preview:
          'Your May month fees is due. Please make the payment before the due date.',
      timeLabel: 'May 10',
      badgeLabel: 'Official',
      category: MessageCategory.school,
      fallbackIcon: Icons.account_balance_wallet_rounded,
      accentColor: Color(0xFFFF3DA7),
      unreadCount: 1,
      isUnread: true,
    ),
    SchoolMessage(
      title: 'Achievements',
      preview:
          'Congratulations! You have been ranked among the top 10 students this month.',
      timeLabel: 'May 09',
      badgeLabel: 'Official',
      category: MessageCategory.school,
      fallbackIcon: Icons.emoji_events_rounded,
      accentColor: DashboardColors.orange,
    ),
  ];

  List<SchoolMessage> get _visibleMessages {
    if (_selectedCategory == MessageCategory.all) {
      return _messages;
    }

    if (_selectedCategory == MessageCategory.unread) {
      return _messages.where((message) => message.isUnread).toList();
    }

    return _messages
        .where((message) => message.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final visibleMessages = _visibleMessages;

    return Scaffold(
      backgroundColor: DashboardColors.pageBg,
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.zero,
            children: [
              MessagesHeader(
                selectedCategory: _selectedCategory,
                filters: _filters,
                onCategoryChanged: (category) {
                  setState(() => _selectedCategory = category);
                },
              ),
              Transform.translate(
                offset: const Offset(0, -28),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Column(
                    children: [
                      for (final message in visibleMessages)
                        MessageCard(message: message),
                      const SizedBox(height: 150),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            right: 30,
            bottom: 118,
            child: const ComposeMessageButton(),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: MessagesBottomNav(
              onHomeTap: () => Navigator.pop(context),
              onProfileTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(),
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
