import 'package:flutter/material.dart';

import '../core/app_assets.dart';
import '../models/report_models.dart';
import 'dashboard_components.dart';

class ReportsHeader extends StatelessWidget {
  final ReportStudentSummary student;
  final VoidCallback onBackTap;

  const ReportsHeader({
    super.key,
    required this.student,
    required this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 36),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF7B32FF),
            Color(0xFF3157FF),
            Color(0xFF1F91FF),
          ],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -20,
            top: 30,
            child: Image.asset(
              AppAssets.pieChart,
              width: 150,
              height: 150,
              fit: BoxFit.contain,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _CircleHeaderButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: onBackTap,
                  ),
                  const Text(
                    '9:41',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Row(
                    children: [
                      _CircleHeaderButton(
                        icon: Icons.search_rounded,
                        onTap: () {},
                      ),
                      const SizedBox(width: 10),
                      _CircleHeaderButton(
                        icon: Icons.calendar_month_rounded,
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 28),
              const Text(
                'Reports',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Track your academic performance',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.92),
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 24),
              ReportsStudentSummaryCard(student: student),
            ],
          ),
        ],
      ),
    );
  }
}

class ReportsStudentSummaryCard extends StatelessWidget {
  final ReportStudentSummary student;

  const ReportsStudentSummaryCard({
    super.key,
    required this.student,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              color: const Color(0xFFE8F1FF),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: DashboardColors.blue,
              size: 38,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _HeaderMetaPill(label: student.className),
                    _HeaderMetaPill(label: student.section),
                    _HeaderMetaPill(label: 'Roll No. ${student.rollNumber}'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TermSelectorBar extends StatelessWidget {
  final List<String> terms;
  final int selectedIndex;
  final ValueChanged<int> onTermSelected;

  const TermSelectorBar({
    super.key,
    required this.terms,
    required this.selectedIndex,
    required this.onTermSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Row(
        children: [
          for (var i = 0; i < terms.length; i++) ...[
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () => onTermSelected(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: selectedIndex == i
                        ? DashboardColors.purple
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Text(
                    terms[i],
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class OverallPerformanceCard extends StatelessWidget {
  final OverallPerformance data;

  const OverallPerformanceCard({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return _ReportSoftCard(
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            child: Icon(
              Icons.workspace_premium_rounded,
              color: DashboardColors.purple.withValues(alpha: 0.18),
              size: 42,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Overall Performance',
                style: TextStyle(
                  color: DashboardColors.navy,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 18),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isNarrow = constraints.maxWidth < 360;

                  if (isNarrow) {
                    return Column(
                      children: [
                        _OverallProgressRing(percent: data.overallPercent),
                        const SizedBox(height: 18),
                        _OverallMiniStats(data: data),
                      ],
                    );
                  }

                  return Row(
                    children: [
                      _OverallProgressRing(percent: data.overallPercent),
                      const SizedBox(width: 16),
                      Expanded(child: _OverallMiniStats(data: data)),
                    ],
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SubjectPerformanceCard extends StatelessWidget {
  final List<SubjectReport> subjects;

  const SubjectPerformanceCard({
    super.key,
    required this.subjects,
  });

  @override
  Widget build(BuildContext context) {
    return _ReportSoftCard(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Subject Wise Performance',
            style: TextStyle(
              color: DashboardColors.navy,
              fontSize: 21,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          for (final subject in subjects)
            _SubjectReportRow(subject: subject),
        ],
      ),
    );
  }
}

class ReportsMotivationBanner extends StatelessWidget {
  final String studentName;

  const ReportsMotivationBanner({
    super.key,
    required this.studentName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF1EBFF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: DashboardColors.purple.withValues(alpha: 0.12)),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.emoji_events_rounded,
              color: Color(0xFFFFB020),
              size: 32,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Great job, $studentName!',
                  style: const TextStyle(
                    color: DashboardColors.navy,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'You have consistently performed well this term. Keep it up!',
                  style: TextStyle(
                    color: DashboardColors.textMuted,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ReportsBottomNav extends StatelessWidget {
  final VoidCallback onHomeTap;
  final VoidCallback? onProfileTap;
  final VoidCallback? onMessagesTap;

  const ReportsBottomNav({
    super.key,
    required this.onHomeTap,
    this.onProfileTap,
    this.onMessagesTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 96,
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 18),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _ReportsNavItem(
            icon: Icons.account_circle_outlined,
            label: 'Profile',
            onTap: onProfileTap,
          ),
          const _ReportsNavItem(
            icon: Icons.school_outlined,
            label: 'Academics',
          ),
          _ReportsHomeButton(onTap: onHomeTap),
          _ReportsNavItem(
            icon: Icons.chat_bubble_outline_rounded,
            label: 'Messages',
            badge: 3,
            onTap: onMessagesTap,
          ),
          const _ReportsNavItem(
            icon: Icons.description_rounded,
            label: 'Reports',
            isSelected: true,
          ),
        ],
      ),
    );
  }
}

class _OverallProgressRing extends StatelessWidget {
  final double percent;

  const _OverallProgressRing({required this.percent});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 132,
      height: 132,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 132,
            height: 132,
            child: CircularProgressIndicator(
              value: percent,
              strokeWidth: 12,
              strokeCap: StrokeCap.round,
              backgroundColor: const Color(0xFFE8EEFF),
              valueColor: const AlwaysStoppedAnimation<Color>(
                DashboardColors.blue,
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${(percent * 100).round()}%',
                style: const TextStyle(
                  color: DashboardColors.navy,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Text(
                'Overall',
                style: TextStyle(
                  color: DashboardColors.textMuted,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OverallMiniStats extends StatelessWidget {
  final OverallPerformance data;

  const _OverallMiniStats({required this.data});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _MiniStatTile(
            icon: Icons.percent_rounded,
            iconColor: DashboardColors.blue,
            label: 'Percentage',
            value: data.percentageLabel,
            status: data.percentageStatus,
            statusColor: DashboardColors.green,
          ),
        ),
        Expanded(
          child: _MiniStatTile(
            icon: Icons.groups_rounded,
            iconColor: DashboardColors.green,
            label: 'Rank',
            value: data.rankLabel,
            status: data.rankStatus,
            statusColor: DashboardColors.textMuted,
          ),
        ),
        Expanded(
          child: _MiniStatTile(
            icon: Icons.person_pin_circle_rounded,
            iconColor: DashboardColors.orange,
            label: 'Attendance',
            value: data.attendanceLabel,
            status: data.attendanceStatus,
            statusColor: DashboardColors.textMuted,
          ),
        ),
      ],
    );
  }
}

class _MiniStatTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final String status;
  final Color statusColor;

  const _MiniStatTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.status,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: DashboardColors.textMuted,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: DashboardColors.navy,
            fontSize: 16,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          status,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: statusColor,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _SubjectReportRow extends StatelessWidget {
  final SubjectReport subject;

  const _SubjectReportRow({required this.subject});

  @override
  Widget build(BuildContext context) {
    final gradeColor = _gradeColor(subject.grade);

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: subject.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(subject.icon, color: subject.color, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        subject.subjectName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: DashboardColors.navy,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: gradeColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        subject.grade,
                        style: TextStyle(
                          color: gradeColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${subject.score}/${subject.maxScore}',
                style: const TextStyle(
                  color: DashboardColors.navy,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.chevron_right_rounded,
                color: DashboardColors.textMuted,
                size: 22,
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: subject.progress,
              minHeight: 8,
              backgroundColor: subject.color.withValues(alpha: 0.12),
              valueColor: AlwaysStoppedAnimation<Color>(subject.color),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subject.statusLabel,
            style: TextStyle(
              color: subject.color,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Color _gradeColor(String grade) {
    if (grade.startsWith('A+')) return DashboardColors.green;
    if (grade.startsWith('A')) return DashboardColors.blue;
    if (grade.startsWith('B')) return DashboardColors.orange;
    return DashboardColors.purple;
  }
}

class _ReportSoftCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const _ReportSoftCard({
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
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

class _HeaderMetaPill extends StatelessWidget {
  final String label;

  const _HeaderMetaPill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _CircleHeaderButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleHeaderButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.16),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }
}

class _ReportsNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int? badge;
  final bool isSelected;
  final VoidCallback? onTap;

  const _ReportsNavItem({
    required this.icon,
    required this.label,
    this.badge,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color =
        isSelected ? DashboardColors.purple : DashboardColors.textMuted;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: SizedBox(
        width: 62,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, color: color, size: 28),
                if (badge != null)
                  Positioned(
                    right: -10,
                    top: -10,
                    child: CircleAvatar(
                      radius: 12,
                      backgroundColor: const Color(0xFFFF4D67),
                      child: Text(
                        '$badge',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportsHomeButton extends StatelessWidget {
  final VoidCallback onTap;

  const _ReportsHomeButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -18),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: 78,
          height: 78,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                DashboardColors.blue,
                DashboardColors.purple,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: DashboardColors.purple.withValues(alpha: 0.38),
                blurRadius: 28,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: const Icon(
            Icons.home_rounded,
            color: Colors.white,
            size: 34,
          ),
        ),
      ),
    );
  }
}