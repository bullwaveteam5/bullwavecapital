import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../constants/routes.dart';
import '../../features/kyc/presentation/provider/bank_verification_provider.dart';

/// Returns true when bank is verified (or user completes verification).
Future<bool> ensureBankVerified(BuildContext context) async {
  final bank = context.read<BankVerificationProvider>();
  if (bank.isVerified) return true;
  final verified = await context.push<bool>(AppRoutes.bankVerification);
  return verified == true;
}
