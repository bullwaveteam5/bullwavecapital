import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/dimensions.dart';
import '../../../../core/constants/routes.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/primary_button.dart';

class DepositScreen extends StatefulWidget {
  const DepositScreen({super.key});

  @override
  State<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends State<DepositScreen> {
  final _amountController = TextEditingController();
  String _paymentMethod = 'UPI';

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Deposit'),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(
              controller: _amountController,
              label: 'Amount',
              hint: 'Enter deposit amount',
              keyboardType: TextInputType.number,
              prefixIcon: const Icon(Icons.currency_rupee),
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            Text('Payment Method', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppDimensions.paddingSm),
            ...['UPI', 'Net Banking', 'Debit Card'].map(
              (method) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(method),
                  trailing: _paymentMethod == method
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : null,
                  onTap: () => setState(() => _paymentMethod = method),
                ),
              ),
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Proceed',
              onPressed: () {
                if (_amountController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Enter deposit amount')),
                  );
                  return;
                }
                context.push(AppRoutes.depositSuccess);
              },
            ),
          ],
        ),
      ),
    );
  }
}
