import 'package:flutter/material.dart';
import 'package:school_management_system/core/app_assets.dart';

import '../models/message_models.dart';
import 'dashboard_components.dart';

class MessagesHeader extends StatelessWidget {
  final MessageCategory selectedCategory;
  final ValueChanged<MessageCategory> onCategoryChanged;
  final List<MessageFilter> filters;

  const MessagesHeader({
    super.key,
    required this.selectedCategory,
    required this.onCategoryChanged,
    required this.filters,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 34),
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
        children: [
          Positioned(
            right: 10,
            top: 116,
            child: Image.asset(
              'assets/images/new_message.png',
              width: 150,
              fit: BoxFit.contain,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _FakeStatusBar(),
              const SizedBox(height: 42),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Messages',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 38,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Stay connected with your school',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _CircleHeaderButton(
                    icon: Icons.search_rounded,
                    onTap: () {},
                  ),
                  const SizedBox(width: 14),
                  _CircleHeaderButton(
                    icon: Icons.filter_list_rounded,
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 64),
              MessageFilterBar(
                filters: filters,
                selectedCategory: selectedCategory,
                onCategoryChanged: onCategoryChanged,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MessageFilterBar extends StatelessWidget {
  final List<MessageFilter> filters;
  final MessageCategory selectedCategory;
  final ValueChanged<MessageCategory> onCategoryChanged;

  const MessageFilterBar({
    super.key,
    required this.filters,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.14),
        ),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (context, index) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = filter.category == selectedCategory;
          return InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () => onCategoryChanged(filter.category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? DashboardColors.purple
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Text(
                filter.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class MessageCard extends StatelessWidget {
  final SchoolMessage message;

  const MessageCard({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.fromLTRB(14, 18, 18, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4C5B93).withValues(alpha: 0.08),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _UnreadDot(isVisible: message.isUnread),
          const SizedBox(width: 14),
          _MessageAvatar(message: message),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        message.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: DashboardColors.navy,
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _MessageBadge(
                      label: message.badgeLabel,
                      color: message.accentColor,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  message.preview,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: DashboardColors.textMuted,
                    fontSize: 16,
                    height: 1.28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 58,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  message.timeLabel,
                  maxLines: 1,
                  style: const TextStyle(
                    color: DashboardColors.textMuted,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 26),
                if (message.unreadCount > 0)
                  _UnreadBadge(count: message.unreadCount)
                else if (message.isMuted)
                  const Icon(
                    Icons.notifications_off_outlined,
                    color: Color(0xFFB3B4D1),
                    size: 25,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ComposeMessageButton extends StatelessWidget {
  const ComposeMessageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () {},
        child: Ink(
          width: 82,
          height: 82,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                DashboardColors.purple,
                DashboardColors.blue,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: DashboardColors.purple.withValues(alpha: 0.38),
                blurRadius: 26,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: const Center(
          child: Icon(
            Icons.edit_rounded,
            color: Colors.white,
            size: 38,
          ),
          ),
        ),
      )
    );
  }
}

class MessagesBottomNav extends StatelessWidget {
  final VoidCallback onHomeTap;
  final VoidCallback? onProfileTap;

  const MessagesBottomNav({
    super.key,
    required this.onHomeTap,
    this.onProfileTap,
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
          _MessageNavItem(
            icon: Icons.account_circle_outlined,
            label: 'Profile',
            onTap: onProfileTap,
          ),
          const _MessageNavItem(
            icon: Icons.school_outlined,
            label: 'Academics',
          ),
          _HomeButton(onTap: onHomeTap),
          const _MessageNavItem(
            icon: Icons.chat_bubble_rounded,
            label: 'Messages',
            badge: 3,
            isSelected: true,
          ),
          const _MessageNavItem(
            icon: Icons.description_outlined,
            label: 'Reports',
          ),
        ],
      ),
    );
  }
}

class _FakeStatusBar extends StatelessWidget {
  const _FakeStatusBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          '9:41',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w800,
          ),
        ),
        Row(
          children: const [
            Icon(Icons.signal_cellular_alt_rounded, color: Colors.white),
            SizedBox(width: 8),
            Icon(Icons.wifi_rounded, color: Colors.white),
            SizedBox(width: 8),
            Icon(Icons.battery_full_rounded, color: Colors.white),
          ],
        ),
      ],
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
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.16),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 30),
      ),
    );
  }
}

class _UnreadDot extends StatelessWidget {
  final bool isVisible;

  const _UnreadDot({required this.isVisible});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: isVisible ? DashboardColors.blue : Colors.transparent,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _MessageAvatar extends StatelessWidget {
  final SchoolMessage message;

  const _MessageAvatar({required this.message});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                message.accentColor.withValues(alpha: 0.85),
                message.accentColor,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: message.accentColor.withValues(alpha: 0.25),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Icon(
            message.fallbackIcon,
            color: Colors.white,
            size: 38,
          ),
        ),
        if (message.showOnlineDot)
          Positioned(
            right: -1,
            bottom: 6,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: DashboardColors.green,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
              ),
            ),
          ),
      ],
    );
  }
}

class _MessageBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _MessageBadge({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  final int count;

  const _UnreadBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 15,
      backgroundColor: const Color(0xFFFF405C),
      child: Text(
        '$count',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _MessageNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int? badge;
  final bool isSelected;
  final VoidCallback? onTap;

  const _MessageNavItem({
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
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeButton extends StatelessWidget {
  final VoidCallback onTap;

  const _HomeButton({required this.onTap});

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