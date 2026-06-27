import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/dimensions.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/custom_dialog.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../dummy/dummy_data.dart';
import '../provider/wallet_provider.dart';

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  final _amountController = TextEditingController();
  String _selectedBank = DummyData.wallet.bankName;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wallet = context.watch<WalletProvider>();

    return Scaffold(
      appBar: const CustomAppBar(title: 'Withdraw'),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Available Balance: ${CurrencyFormatter.format(wallet.wallet.balance)}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.accent),
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            AppTextField(
              controller: _amountController,
              label: 'Enter Amount',
              hint: 'Enter withdrawal amount',
              keyboardType: TextInputType.number,
              prefixIcon: const Icon(Icons.currency_rupee),
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            Text('Select Bank', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppDimensions.paddingSm),
            Card(
              child: ListTile(
                title: Text(DummyData.wallet.bankName),
                subtitle: Text('A/C ${DummyData.wallet.accountNumber}'),
                trailing: _selectedBank == DummyData.wallet.bankName
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : null,
                onTap: () => setState(() => _selectedBank = DummyData.wallet.bankName),
              ),
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Withdraw',
              onPressed: () async {
                final amount = double.tryParse(_amountController.text) ?? 0;
                if (amount <= 0) {
                  AppSnackbar.error(context, 'Enter valid amount');
                  return;
                }
                final success = await wallet.withdraw(amount);
                if (success && context.mounted) {
                  await CustomDialog.showSuccess(
                    context,
                    title: 'Withdrawal Successful',
                    message:
                        '${CurrencyFormatter.format(amount)} will be credited to your bank account within 2-3 business days.',
                    onDone: () => context.pop(),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
