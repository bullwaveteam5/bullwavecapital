import 'package:flutter/material.dart';

class DocumentsSetupProvider extends ChangeNotifier {
  String accountHolderName = '';
  String bankName = '';
  String accountNumber = '';
  String ifscCode = '';
  String panNumber = '';
  bool panUploaded = false;
  bool bankProofUploaded = false;
  bool aadhaarUploaded = false;
  bool isSubmitting = false;
  bool isCompleted = false;

  bool get isFormValid =>
      accountHolderName.length >= 3 &&
      bankName.length >= 3 &&
      accountNumber.length >= 9 &&
      _isValidIfsc(ifscCode) &&
      _isValidPan(panNumber) &&
      panUploaded &&
      bankProofUploaded;

  double get progress {
    var filled = 0;
    if (accountHolderName.isNotEmpty) filled++;
    if (bankName.isNotEmpty) filled++;
    if (accountNumber.isNotEmpty) filled++;
    if (_isValidIfsc(ifscCode)) filled++;
    if (_isValidPan(panNumber)) filled++;
    if (panUploaded) filled++;
    if (bankProofUploaded) filled++;
    return filled / 7;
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

  void uploadPan() {
    panUploaded = true;
    notifyListeners();
  }

  void uploadBankProof() {
    bankProofUploaded = true;
    notifyListeners();
  }

  void uploadAadhaar() {
    aadhaarUploaded = true;
    notifyListeners();
  }

  Future<bool> submit() async {
    if (!isFormValid) return false;
    isSubmitting = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 1200));
    isSubmitting = false;
    isCompleted = true;
    notifyListeners();
    return true;
  }

  bool _isValidIfsc(String value) {
    return RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(value);
  }

  bool _isValidPan(String value) {
    return RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$').hasMatch(value);
  }
}
