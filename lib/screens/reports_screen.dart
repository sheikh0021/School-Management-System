import 'package:flutter/material.dart';
import 'package:school_management_system/screens/messages_screen.dart';
import 'package:school_management_system/screens/profile_screen.dart';

import '../models/report_models.dart';
import '../widgets/dashboard_components.dart';
import '../widgets/report_components.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  int _selectedTermIndex = 0;

  static const _student = ReportStudentSummary(
    name: 'Aarav Sharma',
    className: 'Class 8',
    section: 'Section B',
    rollNumber: '23',
  );

  static const _terms = [
    ReportTermData(
      termLabel: 'Term 1',
      overall: OverallPerformance(
        overallPercent: 0.88,
        percentageLabel: '88%',
        percentageStatus: 'Excellent',
        rankLabel: '3/45',
        rankStatus: 'In Class',
        attendanceLabel: '92%',
        attendanceStatus: 'Present',
      ),
      subjects: [
        SubjectReport(
          subjectName: 'Mathematics',
          grade: 'A+',
          score: 92,
          maxScore: 100,
          statusLabel: 'Excellent',
          icon: Icons.calculate_rounded,
          color: DashboardColors.blue,
        ),
        SubjectReport(
          subjectName: 'Science',
          grade: 'A',
          score: 88,
          maxScore: 100,
          statusLabel: 'Very Good',
          icon: Icons.science_rounded,
          color: Color(0xFFFF5DA2),
        ),
        SubjectReport(
          subjectName: 'English',
          grade: 'A',
          score: 85,
          maxScore: 100,
          statusLabel: 'Very Good',
          icon: Icons.menu_book_rounded,
          color: DashboardColors.orange,
        ),
        SubjectReport(
          subjectName: 'Social Studies',
          grade: 'B+',
          score: 82,
          maxScore: 100,
          statusLabel: 'Good',
          icon: Icons.public_rounded,
          color: Color(0xFF18B7A4),
        ),
        SubjectReport(
          subjectName: 'Hindi',
          grade: 'A+',
          score: 90,
          maxScore: 100,
          statusLabel: 'Excellent',
          icon: Icons.translate_rounded,
          color: DashboardColors.purple,
        ),
      ],
    ),
    ReportTermData(
      termLabel: 'Term 2',
      overall: OverallPerformance(
        overallPercent: 0.84,
        percentageLabel: '84%',
        percentageStatus: 'Very Good',
        rankLabel: '5/45',
        rankStatus: 'In Class',
        attendanceLabel: '90%',
        attendanceStatus: 'Present',
      ),
      subjects: [
        SubjectReport(
          subjectName: 'Mathematics',
          grade: 'A',
          score: 86,
          maxScore: 100,
          statusLabel: 'Very Good',
          icon: Icons.calculate_rounded,
          color: DashboardColors.blue,
        ),
        SubjectReport(
          subjectName: 'Science',
          grade: 'A',
          score: 84,
          maxScore: 100,
          statusLabel: 'Very Good',
          icon: Icons.science_rounded,
          color: Color(0xFFFF5DA2),
        ),
      ],
    ),
    ReportTermData(
      termLabel: 'Term 3',
      overall: OverallPerformance(
        overallPercent: 0.86,
        percentageLabel: '86%',
        percentageStatus: 'Very Good',
        rankLabel: '4/45',
        rankStatus: 'In Class',
        attendanceLabel: '91%',
        attendanceStatus: 'Present',
      ),
      subjects: [],
    ),
    ReportTermData(
      termLabel: 'Final Term',
      overall: OverallPerformance(
        overallPercent: 0.90,
        percentageLabel: '90%',
        percentageStatus: 'Excellent',
        rankLabel: '2/45',
        rankStatus: 'In Class',
        attendanceLabel: '94%',
        attendanceStatus: 'Present',
      ),
      subjects: [],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final activeTerm = _terms[_selectedTermIndex];
    final termLabels = _terms.map((term) => term.termLabel).toList();

    return Scaffold(
      backgroundColor: DashboardColors.pageBg,
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.zero,
            children: [
              ReportsHeader(
                student: _student,
                onBackTap: () => Navigator.pop(context),
              ),
              Transform.translate(
                offset: const Offset(0, -22),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Column(
                    children: [
                      TermSelectorBar(
                        terms: termLabels,
                        selectedIndex: _selectedTermIndex,
                        onTermSelected: (index) {
                          setState(() => _selectedTermIndex = index);
                        },
                      ),
                      const SizedBox(height: 22),
                      OverallPerformanceCard(data: activeTerm.overall),
                      const SizedBox(height: 22),
                      if (activeTerm.subjects.isNotEmpty)
                        SubjectPerformanceCard(subjects: activeTerm.subjects)
                      else
                        const _ReportSoftCard(
                          child: Text(
                            'Detailed subject reports will appear here.',
                            style: TextStyle(
                              color: DashboardColors.textMuted,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      const SizedBox(height: 22),
                      ReportsMotivationBanner(studentName: _student.name),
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
            child: ReportsBottomNav(
              onHomeTap: () => Navigator.pop(context),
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
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportSoftCard extends StatelessWidget {
  final Widget child;

  const _ReportSoftCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4C5B93).withValues(alpha: 0.08),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: child,
    );
  }
}