import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/routes.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/otp_box.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../kyc/presentation/provider/documents_setup_provider.dart';
import '../provider/auth_provider.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final GlobalKey<ModernOtpInputState> _otpKey = GlobalKey<ModernOtpInputState>();
  int _secondsRemaining = 30;
  Timer? _timer;
  bool _isResending = false;
  String _otp = '';

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    setState(() => _secondsRemaining = 30);
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  String _maskedPhone(String phone) {
    if (phone.length != 10) return phone;
    return '${phone.substring(0, 5)} ${phone.substring(5)}';
  }

  Future<void> _verifyOtp() async {
    final auth = context.read<AuthProvider>();
    if (_otp.length != 6 || auth.isLoading) return;

    final router = GoRouter.of(context);
    final docs = context.read<DocumentsSetupProvider>();
    final messenger = ScaffoldMessenger.of(context);

    final success = await auth.verifyOtp(_otp);
    if (!mounted) return;

    if (success) {
      router.go(
        docs.isCompleted ? AppRoutes.home : AppRoutes.documentsSetup,
      );
    } else {
      messenger.showSnackBar(
        SnackBar(
          content: const Text('Invalid OTP. Please enter all 6 digits.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.red,
        ),
      );
      _otpKey.currentState?.clear();
      setState(() => _otp = '');
    }
  }

  Future<void> _resendOtp() async {
    if (_secondsRemaining > 0 || _isResending) return;

    final auth = context.read<AuthProvider>();
    setState(() => _isResending = true);

    final sent = await auth.sendOtp();
    if (!mounted) return;

    setState(() => _isResending = false);

    if (sent) {
      _otpKey.currentState?.clear();
      setState(() => _otp = '');
      _startTimer();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('OTP sent to +91 ${auth.phoneNumber}'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final colors = context.appColors;
    final canResend = _secondsRemaining == 0 && !_isResending;
    final canVerify = _otp.length == 6 && !auth.isLoading;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter OTP',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 10),
              Text(
                'We sent a 6-digit code to',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: colors.textSecondary,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                '+91 ${_maskedPhone(auth.phoneNumber)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 32),
              ModernOtpInput(
                key: _otpKey,
                onChanged: (value) => setState(() => _otp = value),
                onCompleted: (_) => _verifyOtp(),
              ),
              const SizedBox(height: 24),
              Center(
                child: canResend
                    ? TextButton(
                        onPressed: _resendOtp,
                        child: Text(
                          _isResending ? 'Sending...' : 'Resend OTP',
                          style: const TextStyle(
                            color: AppColors.green,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      )
                    : Text(
                        'Resend OTP in 0:${_secondsRemaining.toString().padLeft(2, '0')}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: colors.textMuted,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Verify & Continue',
                isLoading: auth.isLoading,
                onPressed: canVerify ? _verifyOtp : null,
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  'Tip: You can paste the full 6-digit OTP',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
