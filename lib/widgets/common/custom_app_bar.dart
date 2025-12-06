import 'package:flutter/material.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';

/// Custom app bar widget
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final String? userInitials;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.userInitials,
    this.onProfileTap,
    this.onNotificationTap,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.h3),
          if (subtitle != null) Text(subtitle!, style: AppTypography.caption),
        ],
      ),
      actions:
          actions ??
          [
            if (onNotificationTap != null)
              IconButton(
                onPressed: onNotificationTap,
                icon: const Icon(Icons.notifications_outlined),
                color: AppColors.textPrimary,
              ),
            if (userInitials != null)
              Padding(
                padding: const EdgeInsets.only(right: AppConstants.spaceM),
                child: GestureDetector(
                  onTap: onProfileTap,
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColors.accentYellow,
                    child: Text(
                      userInitials!,
                      style: AppTypography.buttonSmall.copyWith(
                        color: AppColors.primaryBackground,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
