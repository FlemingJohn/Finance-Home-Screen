import 'dart:async';
import 'package:flutter/material.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';
import '../common/carousel_dot_indicator.dart';

/// Model for featured offer data
class FeaturedOffer {
  final String title;
  final String description;
  final IconData icon;
  final Gradient gradient;
  final String actionText;
  final VoidCallback? onTap;

  const FeaturedOffer({
    required this.title,
    required this.description,
    required this.icon,
    required this.gradient,
    required this.actionText,
    this.onTap,
  });
}

/// Featured offers carousel widget with auto-play
class FeaturedOffersCarousel extends StatefulWidget {
  final List<FeaturedOffer> offers;
  final Duration autoPlayDuration;

  const FeaturedOffersCarousel({
    super.key,
    required this.offers,
    this.autoPlayDuration = const Duration(seconds: 4),
  });

  @override
  State<FeaturedOffersCarousel> createState() => _FeaturedOffersCarouselState();
}

class _FeaturedOffersCarouselState extends State<FeaturedOffersCarousel> {
  late PageController _pageController;
  int _currentPage = 0;
  Timer? _autoPlayTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoPlay();
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    _autoPlayTimer = Timer.periodic(widget.autoPlayDuration, (timer) {
      if (_currentPage < widget.offers.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: widget.offers.length,
            itemBuilder: (context, index) {
              final offer = widget.offers[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spaceM,
                ),
                child: GestureDetector(
                  onTap: offer.onTap,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: offer.gradient,
                      borderRadius: BorderRadius.circular(AppConstants.radiusL),
                      border: Border.all(
                        color: AppColors.borderColor.withOpacity(0.3),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.spaceL),
                      child: Row(
                        children: [
                          // Icon
                          Container(
                            padding: const EdgeInsets.all(AppConstants.spaceM),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(
                                AppConstants.radiusM,
                              ),
                            ),
                            child: Icon(
                              offer.icon,
                              size: 32,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: AppConstants.spaceM),
                          // Content
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  offer.title,
                                  style: AppTypography.h3.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: AppConstants.spaceXS),
                                Text(
                                  offer.description,
                                  style: AppTypography.bodySmall.copyWith(
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: AppConstants.spaceS),
                                Row(
                                  children: [
                                    Text(
                                      offer.actionText,
                                      style: AppTypography.captionBold.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: AppConstants.spaceXS),
                                    Icon(
                                      Icons.arrow_forward,
                                      size: 14,
                                      color: Colors.white,
                                    ),
                                  ],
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
            },
          ),
        ),
        const SizedBox(height: AppConstants.spaceM),
        CarouselDotIndicator(
          itemCount: widget.offers.length,
          currentIndex: _currentPage,
          activeColor: AppColors.accentYellow,
          inactiveColor: AppColors.borderColor,
        ),
      ],
    );
  }
}
