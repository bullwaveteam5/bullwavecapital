class UserModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String panStatus;
  final String kycStatus;
  final String avatarUrl;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.panStatus,
    required this.kycStatus,
    required this.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        name: json['name'] as String,
        phone: json['phone'] as String,
        email: json['email'] as String,
        panStatus: json['panStatus'] as String,
        kycStatus: json['kycStatus'] as String,
        avatarUrl: json['avatarUrl'] as String,
      );
}
