class WalletModel {
  final double balance;
  final String currency;

  WalletModel({required this.balance, required this.currency});

  Map<String, dynamic> toJson() {
    return {'balance': balance, 'currency': currency};
  }

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      balance: (json['balance'] as num).toDouble(),
      currency: json['currency'] as String,
    );
  }

  WalletModel copyWith({double? balance, String? currency}) {
    return WalletModel(
      balance: balance ?? this.balance,
      currency: currency ?? this.currency,
    );
  }
}
