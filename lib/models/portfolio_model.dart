class PortfolioModel {
  final double totalInvestment;
  final double currentValue;
  final double monthlyProfit;
  final double totalProfit;
  final double growthPercent;

  const PortfolioModel({
    required this.totalInvestment,
    required this.currentValue,
    required this.monthlyProfit,
    required this.totalProfit,
    required this.growthPercent,
  });

  factory PortfolioModel.fromJson(Map<String, dynamic> json) => PortfolioModel(
        totalInvestment: (json['totalInvestment'] as num).toDouble(),
        currentValue: (json['currentValue'] as num).toDouble(),
        monthlyProfit: (json['monthlyProfit'] as num).toDouble(),
        totalProfit: (json['totalProfit'] as num).toDouble(),
        growthPercent: (json['growthPercent'] as num).toDouble(),
      );
}

class AllocationItem {
  final String label;
  final double percentage;
  final int colorValue;

  const AllocationItem({
    required this.label,
    required this.percentage,
    required this.colorValue,
  });
}

class MonthlyEarning {
  final String month;
  final double amount;

  const MonthlyEarning({required this.month, required this.amount});
}
