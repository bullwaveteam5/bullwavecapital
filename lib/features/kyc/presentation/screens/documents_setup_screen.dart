import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/dimensions.dart';
import '../../../../core/constants/routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/custom_dialog.dart';
import '../../../../core/widgets/image_source_bottom_sheet.dart';
import '../../../../core/widgets/primary_button.dart';
import '../provider/documents_setup_provider.dart';
import '../widgets/document_upload_tile.dart';

class DocumentsSetupScreen extends StatefulWidget {
  const DocumentsSetupScreen({super.key});

  @override
  State<DocumentsSetupScreen> createState() => _DocumentsSetupScreenState();
}

class _DocumentsSetupScreenState extends State<DocumentsSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _holderController;
  late final TextEditingController _bankController;
  late final TextEditingController _accountController;
  late final TextEditingController _ifscController;
  late final TextEditingController _panController;

  @override
  void initState() {
    super.initState();
    final provider = context.read<DocumentsSetupProvider>();
    _holderController = TextEditingController(text: provider.accountHolderName);
    _bankController = TextEditingController(text: provider.bankName);
    _accountController = TextEditingController(text: provider.accountNumber);
    _ifscController = TextEditingController(text: provider.ifscCode);
    _panController = TextEditingController(text: provider.panNumber);
  }

  @override
  void dispose() {
    _holderController.dispose();
    _bankController.dispose();
    _accountController.dispose();
    _ifscController.dispose();
    _panController.dispose();
    super.dispose();
  }

  void _showUploadSheet(String documentName, VoidCallback onUploaded) {
    ImageSourceBottomSheet.show(
      context,
      documentName: documentName,
      onUploaded: onUploaded,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DocumentsSetupProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          body: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(
                  AppDimensions.paddingMd,
                  MediaQuery.paddingOf(context).top + 12,
                  AppDimensions.paddingMd,
                  AppDimensions.paddingLg,
                ),
                decoration: const BoxDecoration(
                  gradient: AppColors.paytmHeaderGradient,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.verified_user, color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Complete Your Profile',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              Text(
                                'Add bank & PAN details to start investing',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Colors.white70,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.paddingMd),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: provider.progress,
                        minHeight: 6,
                        backgroundColor: Colors.white24,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${(provider.progress * 100).toInt()}% completed',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Colors.white70,
                          ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    padding: const EdgeInsets.all(AppDimensions.paddingMd),
                    children: [
                      const PaytmSectionHeader(
                        title: 'Bank Details',
                        subtitle: 'Used for withdrawals & profit credits',
                      ),
                      const SizedBox(height: AppDimensions.paddingMd),
                      AppTextField(
                        controller: _holderController,
                        label: 'Account Holder Name',
                        hint: 'As per bank records',
                        textCapitalization: TextCapitalization.words,
                        onChanged: provider.updateAccountHolder,
                        validator: (v) =>
                            v == null || v.length < 3 ? 'Enter valid name' : null,
                      ),
                      const SizedBox(height: AppDimensions.paddingMd),
                      AppTextField(
                        controller: _bankController,
                        label: 'Bank Name',
                        hint: 'e.g. HDFC Bank, SBI',
                        onChanged: provider.updateBankName,
                        validator: (v) =>
                            v == null || v.length < 3 ? 'Enter bank name' : null,
                      ),
                      const SizedBox(height: AppDimensions.paddingMd),
                      AppTextField(
                        controller: _accountController,
                        label: 'Account Number',
                        hint: 'Enter account number',
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        onChanged: provider.updateAccountNumber,
                        validator: (v) =>
                            v == null || v.length < 9 ? 'Enter valid account number' : null,
                      ),
                      const SizedBox(height: AppDimensions.paddingMd),
                      AppTextField(
                        controller: _ifscController,
                        label: 'IFSC Code',
                        hint: 'e.g. HDFC0001234',
                        inputFormatters: [
                          IfscInputFormatter(),
                          LengthLimitingTextInputFormatter(11),
                        ],
                        onChanged: provider.updateIfsc,
                        validator: (v) {
                          if (v == null || !RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(v)) {
                            return 'Enter valid IFSC code';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppDimensions.paddingLg),
                      const PaytmSectionHeader(
                        title: 'PAN Details',
                        subtitle: 'Mandatory for investment compliance',
                      ),
                      const SizedBox(height: AppDimensions.paddingMd),
                      AppTextField(
                        controller: _panController,
                        label: 'PAN Number',
                        hint: 'e.g. ABCDE1234F',
                        inputFormatters: [
                          PanInputFormatter(),
                          LengthLimitingTextInputFormatter(10),
                        ],
                        onChanged: provider.updatePan,
                        validator: (v) {
                          if (v == null ||
                              !RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$').hasMatch(v)) {
                            return 'Enter valid PAN number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppDimensions.paddingLg),
                      const PaytmSectionHeader(title: 'Upload Documents'),
                      const SizedBox(height: AppDimensions.paddingMd),
                      DocumentUploadTile(
                        title: 'PAN Card',
                        subtitle: 'Upload front side of PAN card',
                        icon: Icons.badge_outlined,
                        isUploaded: provider.panUploaded,
                        onTap: () => _showUploadSheet('PAN Card', provider.uploadPan),
                      ),
                      const SizedBox(height: 12),
                      DocumentUploadTile(
                        title: 'Bank Proof',
                        subtitle: 'Cancelled cheque or passbook front page',
                        icon: Icons.account_balance_outlined,
                        isUploaded: provider.bankProofUploaded,
                        onTap: () =>
                            _showUploadSheet('Bank Proof', provider.uploadBankProof),
                      ),
                      const SizedBox(height: 12),
                      DocumentUploadTile(
                        title: 'Aadhaar Card (Optional)',
                        subtitle: 'Upload Aadhaar for faster KYC',
                        icon: Icons.fingerprint,
                        isUploaded: provider.aadhaarUploaded,
                        onTap: () =>
                            _showUploadSheet('Aadhaar Card', provider.uploadAadhaar),
                      ),
                      const SizedBox(height: AppDimensions.paddingXl),
                      PrimaryButton(
                        label: 'Submit & Continue',
                        isLoading: provider.isSubmitting,
                        onPressed: () async {
                          if (!_formKey.currentState!.validate()) return;
                          if (!provider.panUploaded || !provider.bankProofUploaded) {
                            AppSnackbar.error(
                              context,
                              'Please upload PAN card and bank proof',
                            );
                            return;
                          }
                          final router = GoRouter.of(context);
                          final messenger = ScaffoldMessenger.of(context);
                          final success = await provider.submit();
                          if (!mounted) return;
                          if (success) {
                            if (!context.mounted) return;
                            await CustomDialog.showSuccess(
                              context,
                              title: 'Documents Submitted',
                              message:
                                  'Your bank and PAN details have been saved. You can now start investing!',
                              onDone: () => router.go(AppRoutes.home),
                            );
                          } else {
                            messenger.showSnackBar(
                              const SnackBar(
                                content: Text('Please complete all required fields'),
                              ),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: AppDimensions.paddingMd),
                      Center(
                        child: TextButton(
                          onPressed: () => context.go(AppRoutes.home),
                          child: const Text('Skip for now'),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
