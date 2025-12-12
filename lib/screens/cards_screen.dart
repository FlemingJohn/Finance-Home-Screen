import 'package:flutter/material.dart';
import '../config/theme/colors.dart';
import '../config/theme/typography.dart';
import '../config/constants.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/common/section_header.dart';
import '../widgets/cards/credit_card_widget.dart';
import '../widgets/transactions/transaction_list.dart';
import '../services/mock_data_service.dart';

/// Cards screen - Card management view
class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.getUserInfo();
    final cards = MockDataService.getCards();
    final transactions = MockDataService.getTransactions();

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: CustomAppBar(
        title: 'My Cards',
        subtitle: 'Manage your cards',
        userInitials: user.profileImage,
        onNotificationTap: () {},
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppConstants.spaceM),

            // Card Carousel
            SizedBox(
              height: 220,
              child: PageView.builder(
                controller: PageController(viewportFraction: 0.9),
                itemCount: cards.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: AppConstants.spaceM),
                    child: CreditCardWidget(cardInfo: cards[index]),
                  );
                },
              ),
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Card Controls Section
            SectionHeader(title: 'Card Controls'),

            const SizedBox(height: AppConstants.spaceM),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceM,
              ),
              child: Container(
                padding: const EdgeInsets.all(AppConstants.spaceM),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                  border: Border.all(color: AppColors.borderColor, width: 1),
                ),
                child: Column(
                  children: [
                    _ControlItem(
                      icon: Icons.lock_outline,
                      title: 'Freeze Card',
                      subtitle: 'Temporarily disable your card',
                      trailing: Switch(
                        value: false,
                        onChanged: (value) {},
                        activeTrackColor: AppColors.accentGreen,
                      ),
                    ),
                    const Divider(color: AppColors.borderColor),
                    _ControlItem(
                      icon: Icons.credit_card_outlined,
                      title: 'Online Payments',
                      subtitle: 'Enable online transactions',
                      trailing: Switch(
                        value: true,
                        onChanged: (value) {},
                        activeTrackColor: AppColors.accentGreen,
                      ),
                    ),
                    const Divider(color: AppColors.borderColor),
                    _ControlItem(
                      icon: Icons.contactless_outlined,
                      title: 'Contactless',
                      subtitle: 'Enable tap to pay',
                      trailing: Switch(
                        value: true,
                        onChanged: (value) {},
                        activeTrackColor: AppColors.accentGreen,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Recent Activity
            SectionHeader(
              title: 'Recent Activity',
              actionText: 'See All',
              onActionTap: () {},
            ),

            TransactionList(transactions: transactions, maxItems: 4),

            // Extra padding for floating nav bar
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _ControlItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget trailing;

  const _ControlItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.spaceS),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppConstants.spaceS),
            decoration: BoxDecoration(
              color: AppColors.surfaceBackground,
              borderRadius: BorderRadius.circular(AppConstants.radiusS),
            ),
            child: Icon(
              icon,
              color: AppColors.accentYellow,
              size: AppConstants.iconM,
            ),
          ),
          const SizedBox(width: AppConstants.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXS),
                Text(subtitle, style: AppTypography.caption),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
