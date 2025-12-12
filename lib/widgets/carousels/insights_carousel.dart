import 'package:flutter/material.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';

/// Model for insight data
class InsightData {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final InsightType type;

  const InsightData({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.type,
  });
}

/// Insight types for color coding
enum InsightType { success, warning, info, tip }

/// Insights carousel widget
class InsightsCarousel extends StatefulWidget {
  final List<InsightData> insights;

  const InsightsCarousel({super.key, required this.insights});

  @override
  State<InsightsCarousel> createState() => _InsightsCarouselState();
}

class _InsightsCarouselState extends State<InsightsCarousel> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.92);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.spaceM),
          child: Text(
            'Insights & Tips',
            style: AppTypography.h3.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: AppConstants.spaceM),
        SizedBox(
          height: 120,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.insights.length,
            itemBuilder: (context, index) {
              final insight = widget.insights[index];

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spaceS,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(AppConstants.radiusM),
                    border: Border.all(
                      color: insight.color.withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spaceM),
                    child: Row(
                      children: [
                        // Icon
                        Container(
                          padding: const EdgeInsets.all(AppConstants.spaceM),
                          decoration: BoxDecoration(
                            color: insight.color.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(
                              AppConstants.radiusM,
                            ),
                          ),
                          child: Icon(
                            insight.icon,
                            size: 28,
                            color: insight.color,
                          ),
                        ),
                        const SizedBox(width: AppConstants.spaceM),
                        // Content
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      insight.title,
                                      style: AppTypography.bodyMedium.copyWith(
                                        color: AppColors.textPrimary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppConstants.spaceS,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: insight.color.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(
                                        AppConstants.radiusS,
                                      ),
                                    ),
                                    child: Text(
                                      _getTypeLabel(insight.type),
                                      style: AppTypography.caption.copyWith(
                                        color: insight.color,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppConstants.spaceXS),
                              Text(
                                insight.description,
                                style: AppTypography.bodySmall.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _getTypeLabel(InsightType type) {
    switch (type) {
      case InsightType.success:
        return 'SUCCESS';
      case InsightType.warning:
        return 'ALERT';
      case InsightType.info:
        return 'INFO';
      case InsightType.tip:
        return 'TIP';
    }
  }
}
