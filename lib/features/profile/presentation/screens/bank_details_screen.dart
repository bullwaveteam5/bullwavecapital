import 'package:flutter/material.dart';
import '../../../../core/constants/dimensions.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../dummy/dummy_data.dart';

class BankDetailsScreen extends StatelessWidget {
  const BankDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wallet = DummyData.wallet;

    return Scaffold(
      appBar: const CustomAppBar(title: 'Bank Details'),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingLg),
                child: Column(
                  children: [
                    const Icon(Icons.account_balance, size: 48, color: AppColors.primary),
                    const SizedBox(height: 16),
                    _BankRow(label: 'Bank Name', value: wallet.bankName),
                    _BankRow(label: 'Account Number', value: wallet.accountNumber),
                    _BankRow(label: 'IFSC Code', value: wallet.ifsc),
                    _BankRow(label: 'Account Type', value: 'Savings'),
                    _BankRow(label: 'Status', value: 'Verified', valueColor: AppColors.success),
                  ],
                ),
              ),
            ),
            const Spacer(),
            OutlinedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Bank update request submitted')),
                );
              },
              child: const Text('Update Bank Details'),
            ),
          ],
        ),
      ),
    );
  }
}

class _BankRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _BankRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: valueColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
