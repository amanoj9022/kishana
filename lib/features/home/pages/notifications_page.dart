import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/common_widgets.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      _Notif('🚨 Disease Alert', 'Rice Blast detected 12km from your farm in Dharwad', '3h ago', AppColors.error, true),
      _Notif('🌧️ Weather Warning', 'Heavy rainfall expected in next 48 hours', '5h ago', AppColors.info, true),
      _Notif('🛒 Order Update', 'Your NPK 19-19-19 order has been shipped', '1d ago', AppColors.success, false),
      _Notif('💊 Treatment Reminder', 'Apply Tricyclazole spray today (scheduled)', '1d ago', AppColors.warning, false),
      _Notif('📊 Weekly Report', 'Your crop health score improved to 85/100', '2d ago', AppColors.primary, false),
      _Notif('🌱 Tip of the Day', 'Water your rice crops before 8 AM for best results', '3d ago', AppColors.primary, false),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(children: [
                GestureDetector(
                  onTap: () => context.pop(),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                    child: const Icon(Icons.arrow_back_rounded, size: 20),
                  ),
                ),
                const SizedBox(width: 14),
                const Text('Notifications', style: TextStyle(fontFamily: 'Poppins', fontSize: 20, fontWeight: FontWeight.w700)),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: const Text('Clear all', style: TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary)),
                ),
              ]),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: notifications.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final notif = notifications[index];
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: notif.isUnread ? notif.color.withOpacity(0.04) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: notif.isUnread ? notif.color.withOpacity(0.15) : AppColors.border.withOpacity(0.5)),
                    ),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(
                        width: 8, height: 8,
                        margin: const EdgeInsets.only(top: 6),
                        decoration: BoxDecoration(
                          color: notif.isUnread ? notif.color : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(notif.title, style: TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: notif.isUnread ? FontWeight.w600 : FontWeight.w500)),
                        const SizedBox(height: 4),
                        Text(notif.message, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: AppColors.textSecondary, height: 1.4)),
                        const SizedBox(height: 6),
                        Text(notif.time, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: AppColors.textHint)),
                      ])),
                    ]),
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

class _Notif {
  final String title, message, time;
  final Color color;
  final bool isUnread;
  _Notif(this.title, this.message, this.time, this.color, this.isUnread);
}
