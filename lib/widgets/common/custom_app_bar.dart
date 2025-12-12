import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';
import '../../providers/theme_provider.dart';
import 'theme_toggle_button.dart';

/// Enhanced custom app bar widget with professional styling
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final String? userInitials;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onSearchTap;
  final List<Widget>? actions;
  final bool showSearch;

  const CustomAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.userInitials,
    this.onProfileTap,
    this.onNotificationTap,
    this.onSearchTap,
    this.actions,
    this.showSearch = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDarkMode;
    final textPrimary = isDark
        ? AppColors.textPrimary
        : AppColorsLight.textPrimary;
    final textSecondary = isDark
        ? AppColors.textSecondary
        : AppColorsLight.textSecondary;
    final accentYellow = isDark
        ? AppColors.accentYellow
        : AppColorsLight.accentYellow;
    final accentGreen = isDark
        ? AppColors.accentGreen
        : AppColorsLight.accentGreen;
    final primaryBg = isDark
        ? AppColors.primaryBackground
        : AppColorsLight.primaryBackground;
    final cardBg = isDark
        ? AppColors.cardBackground
        : AppColorsLight.cardBackground;

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      toolbarHeight: 70,
      title: Row(
        children: [
          // Dashboard Icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [accentYellow, accentGreen],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.dashboard_rounded, color: primaryBg, size: 24),
          ),
          const SizedBox(width: AppConstants.spaceM),
          // Title and Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: AppTypography.h3.copyWith(
                    color: textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: AppTypography.caption.copyWith(
                      color: textSecondary,
                      fontSize: 13,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      actions:
          actions ??
          [
            // Search Button
            if (showSearch)
              Container(
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: cardBg.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark
                        ? AppColors.borderColor
                        : AppColorsLight.borderColor,
                    width: 1,
                  ),
                ),
                child: IconButton(
                  onPressed: onSearchTap ?? () {},
                  icon: const Icon(Icons.search_rounded),
                  color: textPrimary,
                  tooltip: 'Search',
                ),
              ),

            // Notification Button
            if (onNotificationTap != null)
              Container(
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: cardBg.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark
                        ? AppColors.borderColor
                        : AppColorsLight.borderColor,
                    width: 1,
                  ),
                ),
                child: Stack(
                  children: [
                    IconButton(
                      onPressed: onNotificationTap,
                      icon: const Icon(Icons.notifications_outlined),
                      color: textPrimary,
                      tooltip: 'Notifications',
                    ),
                    // Notification badge
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.error
                              : AppColorsLight.error,
                          shape: BoxShape.circle,
                          border: Border.all(color: primaryBg, width: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Theme Toggle Button
            Container(
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: cardBg.withOpacity(0.5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark
                      ? AppColors.borderColor
                      : AppColorsLight.borderColor,
                  width: 1,
                ),
              ),
              child: const ThemeToggleButton(),
            ),

            // Profile Avatar with Status
            if (userInitials != null)
              Padding(
                padding: const EdgeInsets.only(right: AppConstants.spaceM),
                child: GestureDetector(
                  onTap: onProfileTap,
                  child: Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [accentYellow, accentGreen],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: accentYellow.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 20,
                          backgroundColor: cardBg,
                          child: Text(
                            userInitials!,
                            style: AppTypography.buttonSmall.copyWith(
                              color: textPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      // Online status indicator
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: accentGreen,
                            shape: BoxShape.circle,
                            border: Border.all(color: primaryBg, width: 2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
