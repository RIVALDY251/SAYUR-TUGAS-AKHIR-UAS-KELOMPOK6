import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'profile_screen.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<NotificationItem> _notifications = [
    NotificationItem(
      title: 'Apply Success',
      subtitle: 'You has apply an job in Queenify Group as UI Designer',
      timeAgo: '10h ago',
      hasIcon: true,
      isRead: false,
    ),
    NotificationItem(
      title: 'Interview Calls',
      subtitle: 'Congratulations! You have interview calls',
      timeAgo: '9h ago',
      hasIcon: true,
      isRead: false,
    ),
    NotificationItem(
      title: 'Apply Success',
      subtitle: 'You has apply an job in Queenify Group as UI Designer',
      timeAgo: '8h ago',
      hasIcon: true,
      isRead: false,
    ),
    NotificationItem(
      title: 'Complete your profile',
      subtitle: 'Please verify your profile information to continue using this app',
      timeAgo: '4h ago',
      hasIcon: false,
      isRead: false,
    ),
    NotificationItem(
      title: 'Interview Calls',
      subtitle: 'Congratulations! You have interview calls',
      timeAgo: '9h ago',
      hasIcon: true,
      isRead: false,
    ),
    NotificationItem(
      title: 'Complete your profile',
      subtitle: 'Please verify your profile information to continue using this app',
      timeAgo: '4h ago',
      hasIcon: false,
      isRead: false,
    ),
  ];

  void _markAsRead(int index) {
    setState(() {
      _notifications[index].isRead = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Profile Icon (Left)
                  IconButton(
                    icon: const Icon(
                      Icons.person_outline,
                      size: 24,
                      color: Color(0xFF111827),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                  ),
                  // Title (Center)
                  const Expanded(
                    child: Text(
                      'Notifications',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                  ),
                  // Arrow Icon (Right)
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_forward,
                      size: 24,
                      color: Color(0xFF111827),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
            // Notifications List
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: _notifications.length,
                separatorBuilder: (context, index) => const Divider(
                  height: 1,
                  thickness: 1,
                  color: Color(0xFFE5E7EB),
                ),
                itemBuilder: (context, index) {
                  final notification = _notifications[index];
                  return _NotificationItem(
                    notification: notification,
                    onMarkAsRead: () => _markAsRead(index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationItem {
  final String title;
  final String subtitle;
  final String timeAgo;
  final bool hasIcon;
  bool isRead;

  NotificationItem({
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    required this.hasIcon,
    this.isRead = false,
  });
}

class _NotificationItem extends StatelessWidget {
  final NotificationItem notification;
  final VoidCallback onMarkAsRead;

  const _NotificationItem({
    required this.notification,
    required this.onMarkAsRead,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Mark as read link (Left)
          GestureDetector(
            onTap: onMarkAsRead,
            child: Text(
              'Mark as read',
              style: TextStyle(
                fontSize: 14,
                color: notification.isRead ? Colors.grey[400] : AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Notification Content (Right)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title with icon
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ),
                    if (notification.hasIcon)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                // Subtitle
                Text(
                  notification.subtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 4),
                // Timestamp
                Text(
                  notification.timeAgo,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9CA3AF),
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

