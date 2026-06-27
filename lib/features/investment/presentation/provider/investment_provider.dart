import 'package:flutter/material.dart';
import '../../../../dummy/dummy_data.dart';
import '../../../../models/investment_model.dart';

class InvestmentProvider extends ChangeNotifier {
  double _investmentAmount = DummyData.defaultPlan.minimumInvestment;
  bool _isLoading = false;
  final List<FaqItem> _faqs = DummyData.investmentFaqs
      .map((f) => FaqItem(question: f.question, answer: f.answer))
      .toList();

  double get investmentAmount => _investmentAmount;
  bool get isLoading => _isLoading;
  List<FaqItem> get faqs => _faqs;
  InvestmentPlanModel get plan => DummyData.defaultPlan;

  double get expectedMonthlyReturn =>
      _investmentAmount * (plan.monthlyReturnRate / 100);

  double get estimatedAnnualReturn =>
      _investmentAmount * (plan.annualReturnRate / 100);

  void setInvestmentAmount(double value) {
    _investmentAmount = value;
    notifyListeners();
  }

  void toggleFaq(int index) {
    _faqs[index] = _faqs[index].copyWith(
      isExpanded: !_faqs[index].isExpanded,
    );
    notifyListeners();
  }

  Future<bool> invest() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _isLoading = false;
    notifyListeners();
    return true;
  }
}
