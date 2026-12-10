/// Represents the local user's resource balances.
class UserData {
  const UserData({
    required this.id,
    this.name,
    this.coinBalance,
    this.foodBalance,
  });

  /// Creates a user from a JSON-compatible map.
  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] as String,
      name: json['name']?.toString(),
      coinBalance: int.tryParse(json['coinBalance']?.toString() ?? '0') ?? 0,
      foodBalance: int.tryParse(json['foodBalance']?.toString() ?? '0') ?? 0,
    );
  }

  final String id;
  final String? name;
  final int? coinBalance;
  final int? foodBalance;

  /// Creates a copy with selectively updated balances.
  UserData copyWith({
    String? id,
    String? name,
    int? coinBalance,
    int? foodBalance,
  }) {
    return UserData(
      id: id ?? this.id,
      name: name ?? this.name,
      coinBalance: coinBalance ?? this.coinBalance,
      foodBalance: foodBalance ?? this.foodBalance,
    );
  }

  /// Converts this user to a JSON-compatible map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'coinBalance': coinBalance,
      'foodBalance': foodBalance,
    };
  }
}
