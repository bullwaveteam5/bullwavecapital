import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/dimensions.dart';
import '../../../../core/constants/routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/image_source_bottom_sheet.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../kyc/presentation/provider/documents_setup_provider.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final docs = context.watch<DocumentsSetupProvider>();

    return Scaffold(
      appBar: const CustomAppBar(title: 'My Documents'),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        children: [
          if (docs.isCompleted) ...[
            Card(
              clipBehavior: Clip.antiAlias,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.paytmHeaderGradient,
                ),
                padding: const EdgeInsets.all(AppDimensions.paddingLg),
                child: Row(
                  children: [
                    const Icon(Icons.verified, color: AppColors.accent, size: 36),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'KYC Verified',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          Text(
                            'All documents submitted successfully',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.white70,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            _SectionTitle(title: 'Bank Details'),
            const SizedBox(height: AppDimensions.paddingSm),
            _InfoCard(
              items: [
                _InfoItem('Account Holder', docs.accountHolderName),
                _InfoItem('Bank Name', docs.bankName),
                _InfoItem('Account Number', docs.accountNumber),
                _InfoItem('IFSC Code', docs.ifscCode),
              ],
            ),
            const SizedBox(height: AppDimensions.paddingLg),
            _SectionTitle(title: 'Identity Documents'),
            const SizedBox(height: AppDimensions.paddingSm),
            _DocTile(
              name: 'PAN Card',
              number: docs.panNumber,
              uploaded: docs.panUploaded,
            ),
            _DocTile(
              name: 'Bank Proof',
              subtitle: 'Cancelled cheque / Passbook',
              uploaded: docs.bankProofUploaded,
            ),
            _DocTile(
              name: 'Aadhaar Card',
              subtitle: 'Optional',
              uploaded: docs.aadhaarUploaded,
            ),
          ] else ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingLg),
                child: Column(
                  children: [
                    Icon(
                      Icons.folder_open_outlined,
                      size: 56,
                      color: AppColors.accent.withValues(alpha: 0.8),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Documents Not Added',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Add your bank details, IFSC code and PAN card to start investing securely.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppDimensions.paddingLg),
                    PrimaryButton(
                      label: 'Add Documents',
                      onPressed: () => context.push(AppRoutes.documentsSetup),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: AppDimensions.paddingMd),
          OutlinedButton.icon(
            onPressed: () => context.push(AppRoutes.documentsSetup),
            icon: const Icon(Icons.edit_outlined),
            label: Text(docs.isCompleted ? 'Update Documents' : 'Complete Setup'),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
    );
  }
}

class _InfoItem {
  final String label;
  final String value;
  const _InfoItem(this.label, this.value);
}

class _InfoCard extends StatelessWidget {
  final List<_InfoItem> items;
  const _InfoCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        child: Column(
          children: items
              .map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.label, style: Theme.of(context).textTheme.bodyMedium),
                      Flexible(
                        child: Text(
                          item.value.isEmpty ? '—' : item.value,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class _DocTile extends StatelessWidget {
  final String name;
  final String? number;
  final String? subtitle;
  final bool uploaded;

  const _DocTile({
    required this.name,
    this.number,
    this.subtitle,
    required this.uploaded,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: uploaded
                ? AppColors.success.withValues(alpha: 0.1)
                : AppColors.warning.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            uploaded ? Icons.check_circle : Icons.upload_file,
            color: uploaded ? AppColors.success : AppColors.warning,
          ),
        ),
        title: Text(name),
        subtitle: Text(number ?? subtitle ?? (uploaded ? 'Uploaded' : 'Pending')),
        trailing: uploaded
            ? const Icon(Icons.download_outlined, color: AppColors.primary)
            : const Icon(Icons.upload_file_outlined, color: AppColors.primary),
        onTap: () {
          if (uploaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Downloading $name...')),
            );
          } else {
            ImageSourceBottomSheet.show(
              context,
              documentName: name,
              onUploaded: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$name marked for upload — complete in setup')),
                );
              },
            );
          }
        },
      ),
    );
  }
}
