class TransactionModel {
  final String id;
  final String recipientName;
  final String recipientEmail;
  final String recipientBank;
  final String recipientAccount;
  final double amount;
  final String currency;
  final DateTime timestamp;
  final TransactionStatus status;

  TransactionModel({
    required this.id,
    required this.recipientName,
    required this.recipientEmail,
    required this.recipientBank,
    required this.recipientAccount,
    required this.amount,
    required this.currency,
    required this.timestamp,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'recipientName': recipientName,
      'recipientEmail': recipientEmail,
      'recipientBank': recipientBank,
      'recipientAccount': recipientAccount,
      'amount': amount,
      'currency': currency,
      'timestamp': timestamp.toIso8601String(),
      'status': status.name,
    };
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      recipientName: json['recipientName'] as String,
      recipientEmail: json['recipientEmail'] as String,
      recipientBank: json['recipientBank'] as String,
      recipientAccount: json['recipientAccount'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      status: TransactionStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => TransactionStatus.completed,
      ),
    );
  }
}

enum TransactionStatus { pending, completed, failed }
