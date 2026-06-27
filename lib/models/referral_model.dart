class ReferralModel {
  final String code;
  final int totalReferrals;
  final double totalRewards;
  final List<ReferralReward> rewardsHistory;

  const ReferralModel({
    required this.code,
    required this.totalReferrals,
    required this.totalRewards,
    required this.rewardsHistory,
  });
}

class ReferralReward {
  final String friendName;
  final double amount;
  final DateTime date;

  const ReferralReward({
    required this.friendName,
    required this.amount,
    required this.date,
  });
}
