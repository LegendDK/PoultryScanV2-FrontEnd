import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../models/app_notification.dart';
import '../../../providers/language_provider.dart';

class NotificationCard extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const NotificationCard({
    super.key,
    required this.notification,
    this.onTap,
    this.onDelete,
  });

  IconData _getIcon() {
    switch (notification.type) {
      case NotificationType.disease:
        return Icons.warning_amber_rounded;
      case NotificationType.tip:
        return Icons.lightbulb_outline_rounded;
      case NotificationType.update:
        return Icons.update_rounded;
      case NotificationType.reminder:
        return Icons.access_time_rounded;
      case NotificationType.export:
        return Icons.picture_as_pdf_outlined;
    }
  }

  Color _getColor() {
    switch (notification.type) {
      case NotificationType.disease:
        return const Color(0xffE25C5C);
      case NotificationType.tip:
        return const Color(0xff43936C);
      case NotificationType.update:
        return const Color(0xff3B82F6);
      case NotificationType.reminder:
        return const Color(0xffF59E0B);
      case NotificationType.export:
        return Colors.purple;
    }
  }

  Color _getBgColor() {
    switch (notification.type) {
      case NotificationType.disease:
        return const Color(0xffFFF2F2);
      case NotificationType.tip:
        return const Color(0xffE9F8EF);
      case NotificationType.update:
        return const Color(0xffEFF6FF);
      case NotificationType.reminder:
        return const Color(0xffFFF9E6);
      case NotificationType.export:
        return Colors.purple.withOpacity(0.05);
    }
  }

  String _formatTime(LanguageProvider lp) {
    final now = DateTime.now();
    final diff = now.difference(notification.createdAt);
    final isEn = lp.isEnglish;

    if (diff.inMinutes < 60) {
      return "${diff.inMinutes} ${isEn ? 'mins ago' : 'mnt yang lalu'}";
    } else if (diff.inHours < 24) {
      return "${diff.inHours} ${isEn ? 'hours ago' : 'jam yang lalu'}";
    } else if (diff.inDays < 7) {
      return "${diff.inDays} ${isEn ? 'days ago' : 'hari yang lalu'}";
    } else {
      return DateFormat('dd MMM yyyy', lp.locale.languageCode).format(notification.createdAt);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lp = context.watch<LanguageProvider>();
    final iconColor = _getColor();
    final bgColor = isDark ? iconColor.withOpacity(0.1) : _getBgColor();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete?.call(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(24),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xff14221D) : Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: !notification.isRead ? Border(left: BorderSide(color: iconColor, width: 4)) : null,
            boxShadow: isDark ? [] : [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(isSmallScreen ? 8 : 10),
                  decoration: BoxDecoration(
                    color: bgColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(_getIcon(), color: iconColor, size: isSmallScreen ? 18 : 20),
                ),
                SizedBox(width: isSmallScreen ? 12 : 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              lp.translate(notification.title, notification.title),
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: isSmallScreen ? 14 : 16,
                                color: isDark ? Colors.white : const Color(0xff1F2937),
                              ),
                            ),
                          ),
                          if (!notification.isRead)
                            Padding(
                              padding: const EdgeInsets.only(top: 4, left: 8),
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: Color(0xff43936C),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        lp.translateDynamic(notification.description),
                        style: GoogleFonts.poppins(
                          fontSize: isSmallScreen ? 12 : 13,
                          color: isDark ? Colors.white60 : Colors.grey[600],
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _formatTime(lp),
                        style: GoogleFonts.poppins(
                          fontSize: isSmallScreen ? 10 : 11,
                          color: isDark ? Colors.white38 : Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
