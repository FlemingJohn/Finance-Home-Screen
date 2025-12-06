/// User model
class User {
  final String id;
  final String name;
  final String email;
  final String profileImage;
  final String accountNumber;
  final double totalBalance;
  final double weeklyGrowth;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.profileImage,
    required this.accountNumber,
    required this.totalBalance,
    required this.weeklyGrowth,
  });

  /// Create a copy with modified fields
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImage,
    String? accountNumber,
    double? totalBalance,
    double? weeklyGrowth,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      accountNumber: accountNumber ?? this.accountNumber,
      totalBalance: totalBalance ?? this.totalBalance,
      weeklyGrowth: weeklyGrowth ?? this.weeklyGrowth,
    );
  }

  /// Create from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      profileImage: json['profileImage'] as String,
      accountNumber: json['accountNumber'] as String,
      totalBalance: (json['totalBalance'] as num).toDouble(),
      weeklyGrowth: (json['weeklyGrowth'] as num).toDouble(),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profileImage': profileImage,
      'accountNumber': accountNumber,
      'totalBalance': totalBalance,
      'weeklyGrowth': weeklyGrowth,
    };
  }
}
