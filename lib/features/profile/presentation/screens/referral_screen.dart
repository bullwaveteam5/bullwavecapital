import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/dimensions.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/custom_dialog.dart';
import '../../../../dummy/dummy_data.dart';

class ReferralScreen extends StatelessWidget {
  const ReferralScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final referral = DummyData.referral;

    return Scaffold(
      appBar: AppBar(title: const Text('Refer & Earn')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.paddingLg),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryLight],
                ),
                borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
              ),
              child: Column(
                children: [
                  Text(
                    'Invite Friends',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Earn ₹5,000 for every successful referral',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            Text('Your Referral Code', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppDimensions.paddingSm),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingMd),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        referral.code,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: AppColors.primary,
                              letterSpacing: 2,
                            ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: referral.code));
                        AppSnackbar.success(context, 'Referral code copied!');
                      },
                      icon: const Icon(Icons.copy),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.paddingMd),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      AppSnackbar.success(context, 'Share link copied!');
                    },
                    icon: const Icon(Icons.share),
                    label: const Text('Share'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            Row(
              children: [
                Expanded(
                  child: _ReferralStat(label: 'Referrals', value: '${referral.totalReferrals}'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ReferralStat(
                    label: 'Total Rewards',
                    value: '₹${referral.totalRewards.toInt()}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            Text('Rewards History', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppDimensions.paddingSm),
            ...referral.rewardsHistory.map(
              (reward) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.accent,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(reward.friendName),
                  subtitle: Text(DateFormatter.display(reward.date)),
                  trailing: Text(
                    '₹${reward.amount.toInt()}',
                    style: const TextStyle(
                      color: AppColors.accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReferralStat extends StatelessWidget {
  final String label;
  final String value;

  const _ReferralStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        child: Column(
          children: [
            Text(label, style: Theme.of(context).textTheme.bodySmall),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
