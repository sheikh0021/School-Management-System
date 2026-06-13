import 'package:flutter/material.dart';
import 'package:school_management_system/screens/messages_screen.dart';
import 'package:school_management_system/screens/reports_screen.dart';

import '../models/profile_models.dart';
import '../widgets/dashboard_components.dart';
import '../widgets/profile_components.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const profile = ProfileInfo(
      name: 'Aarav Sharma',
      className: 'Class 8',
      section: 'Section B',
      rollNumber: '23',
      admissionNumber: 'SMS-2025-0823',
      email: 'aarav.sharma@studentmail.com',
      phone: '+91 98765 43210',
      guardianName: 'Priya Sharma',
      guardianPhone: '+91 91234 56780',
      address: '24 Green Park Road, New Delhi',
    );

    const stats = [
      ProfileStat(
        title: 'Attendance',
        value: '94%',
        footer: 'Excellent',
        icon: Icons.fact_check_rounded,
        color: DashboardColors.purple,
      ),
      ProfileStat(
        title: 'Average',
        value: '87%',
        footer: 'Above Avg',
        icon: Icons.query_stats_rounded,
        color: DashboardColors.green,
      ),
      ProfileStat(
        title: 'Rank',
        value: '5/45',
        footer: 'Top Performer',
        icon: Icons.emoji_events_rounded,
        color: DashboardColors.orange,
      ),
    ];

    const personalDetails = [
      ProfileDetail(
        label: 'Full Name',
        value: 'Aarav Sharma',
        icon: Icons.person_rounded,
        color: DashboardColors.purple,
      ),
      ProfileDetail(
        label: 'Admission Number',
        value: 'SMS-2025-0823',
        icon: Icons.badge_rounded,
        color: DashboardColors.blue,
      ),
      ProfileDetail(
        label: 'Class',
        value: 'Class 8',
        icon: Icons.school_rounded,
        color: DashboardColors.green,
      ),
      ProfileDetail(
        label: 'Section',
        value: 'Section B',
        icon: Icons.groups_rounded,
        color: DashboardColors.orange,
      ),
      ProfileDetail(
        label: 'Roll Number',
        value: '23',
        icon: Icons.tag_rounded,
        color: DashboardColors.purple,
      ),
      ProfileDetail(
        label: 'Email',
        value: 'aarav.sharma@studentmail.com',
        icon: Icons.email_rounded,
        color: DashboardColors.blue,
      ),
      ProfileDetail(
        label: 'Phone',
        value: '+91 98765 43210',
        icon: Icons.phone_rounded,
        color: DashboardColors.green,
      ),
    ];

    const guardianDetails = [
      ProfileDetail(
        label: 'Guardian Name',
        value: 'Priya Sharma',
        icon: Icons.family_restroom_rounded,
        color: DashboardColors.purple,
      ),
      ProfileDetail(
        label: 'Relationship',
        value: 'Mother',
        icon: Icons.favorite_rounded,
        color: DashboardColors.orange,
      ),
      ProfileDetail(
        label: 'Guardian Phone',
        value: '+91 91234 56780',
        icon: Icons.phone_in_talk_rounded,
        color: DashboardColors.green,
      ),
      ProfileDetail(
        label: 'Address',
        value: '24 Green Park Road, New Delhi',
        icon: Icons.location_on_rounded,
        color: DashboardColors.blue,
      ),
    ];

    const actions = [
      ProfileAction(
        title: 'Edit Profile',
        subtitle: 'Update student details',
        icon: Icons.edit_rounded,
        color: DashboardColors.purple,
      ),
      ProfileAction(
        title: 'Change Password',
        subtitle: 'Keep your account secure',
        icon: Icons.lock_reset_rounded,
        color: DashboardColors.blue,
      ),
      ProfileAction(
        title: 'Notification Settings',
        subtitle: 'Manage app alerts',
        icon: Icons.notifications_rounded,
        color: DashboardColors.green,
      ),
      ProfileAction(
        title: 'Logout',
        subtitle: 'Sign out from this device',
        icon: Icons.logout_rounded,
        color: Color(0xFFFF4D67),
      ),
    ];

    return Scaffold(
      backgroundColor: DashboardColors.pageBg,
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.zero,
            children: [
              ProfileHeader(onBackTap: () => Navigator.pop(context)),
              Transform.translate(
                offset: const Offset(0, -28),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Column(
                    children: [
                      const ProfileSummaryCard(profile: profile),
                      const SizedBox(height: 22),
                      const ProfileStatGrid(stats: stats),
                      const SizedBox(height: 22),
                      const ProfileDetailCard(
                        title: 'Personal Information',
                        icon: Icons.assignment_ind_rounded,
                        details: personalDetails,
                      ),
                      const SizedBox(height: 22),
                      const ProfileDetailCard(
                        title: 'Guardian Information',
                        icon: Icons.family_restroom_rounded,
                        details: guardianDetails,
                      ),
                      const SizedBox(height: 22),
                      const ProfileActionList(actions: actions),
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
            child: ProfileBottomNav(
              onHomeTap: () {
                Navigator.popUntil(context, (route) => route.isFirst);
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
