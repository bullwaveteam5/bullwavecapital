import 'package:flutter/material.dart';

enum BankVerificationStep { details, verify, success }

class BankVerificationProvider extends ChangeNotifier {
  String accountHolderName = '';
  String bankName = '';
  String accountNumber = '';
  String ifscCode = '';
  String panNumber = '';
  BankVerificationStep step = BankVerificationStep.details;
  bool isVerifying = false;
  bool isVerified = false;

  bool get isFormValid =>
      accountHolderName.length >= 3 &&
      bankName.length >= 3 &&
      accountNumber.length >= 9 &&
      _isValidIfsc(ifscCode) &&
      _isValidPan(panNumber);

  String get maskedAccountNumber {
    if (accountNumber.length < 4) return accountNumber;
    return '•••• ${accountNumber.substring(accountNumber.length - 4)}';
  }

  double get progress {
    if (isVerified) return 1;
    if (step == BankVerificationStep.verify) return 0.75;
    var filled = 0;
    if (accountHolderName.isNotEmpty) filled++;
    if (bankName.isNotEmpty) filled++;
    if (accountNumber.isNotEmpty) filled++;
    if (_isValidIfsc(ifscCode)) filled++;
    if (_isValidPan(panNumber)) filled++;
    return filled / 5 * 0.6;
  }

  void updateAccountHolder(String value) {
    accountHolderName = value;
    notifyListeners();
  }

  void updateBankName(String value) {
    bankName = value;
    notifyListeners();
  }

  void updateAccountNumber(String value) {
    accountNumber = value;
    notifyListeners();
  }

  void updateIfsc(String value) {
    ifscCode = value.toUpperCase();
    notifyListeners();
  }

  void updatePan(String value) {
    panNumber = value.toUpperCase();
    notifyListeners();
  }

  bool proceedToVerify() {
    if (!isFormValid) return false;
    step = BankVerificationStep.verify;
    notifyListeners();
    return true;
  }

  Future<bool> verifyAccount() async {
    if (!isFormValid) return false;
    isVerifying = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    isVerifying = false;
    isVerified = true;
    step = BankVerificationStep.success;
    notifyListeners();
    return true;
  }

  void resetToDetails() {
    step = BankVerificationStep.details;
    notifyListeners();
  }

  bool _isValidIfsc(String value) {
    return RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(value);
  }

  bool _isValidPan(String value) {
    return RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$').hasMatch(value);
  }
}
