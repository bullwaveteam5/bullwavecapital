import 'package:flutter/material.dart';
import '../../../../dummy/dummy_data.dart';

class KycProvider extends ChangeNotifier {
  int _currentStep = 0;
  final Map<String, bool> _uploads = {};
  bool _isSubmitting = false;

  int get currentStep => _currentStep;
  int get totalSteps => DummyData.kycSteps.length;
  double get progress => (_currentStep + 1) / totalSteps;
  bool get isSubmitting => _isSubmitting;
  List<Map<String, String>> get steps => DummyData.kycSteps;

  bool isStepUploaded(String key) => _uploads[key] ?? false;

  void uploadDocument(String key) {
    _uploads[key] = true;
    if (_currentStep < totalSteps - 1) {
      _currentStep++;
    }
    notifyListeners();
  }

  Future<bool> submit() async {
    _isSubmitting = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _isSubmitting = false;
    notifyListeners();
    return _uploads.length >= totalSteps;
  }
}
