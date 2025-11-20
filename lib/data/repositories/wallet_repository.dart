import 'package:uuid/uuid.dart';
import '../datasources/local_data_source.dart';
import '../models/transaction_model.dart';
import '../models/wallet_model.dart';
import '../../core/constants/app_constants.dart';

class WalletRepository {
  final LocalDataSource _localDataSource;
  final Uuid _uuid = const Uuid();

  WalletRepository(this._localDataSource);

  WalletModel? getWallet() {
    return _localDataSource.getWallet();
  }

  List<TransactionModel> getTransactions() {
    final transactions = _localDataSource.getTransactions();
    // Sort by timestamp descending (most recent first)
    transactions.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return transactions;
  }

  Future<TransferResult> sendMoney({
    required String recipientName,
    required String recipientEmail,
    required String recipientBank,
    required String recipientAccount,
    required double amount,
    required String currency,
  }) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 2));

    final wallet = _localDataSource.getWallet();
    if (wallet == null) {
      return TransferResult(success: false, message: 'Wallet not found');
    }

    // Check sufficient balance
    if (wallet.balance < amount) {
      return TransferResult(success: false, message: 'Insufficient balance');
    }

    // Create transaction
    final transaction = TransactionModel(
      id: _uuid.v4(),
      recipientName: recipientName,
      recipientEmail: recipientEmail,
      recipientBank: recipientBank,
      recipientAccount: recipientAccount,
      amount: amount,
      currency: currency,
      timestamp: DateTime.now(),
      status: TransactionStatus.completed,
    );

    // Update balance
    final updatedWallet = wallet.copyWith(balance: wallet.balance - amount);

    // Save wallet and transaction
    final walletSaved = await _localDataSource.saveWallet(updatedWallet);
    if (!walletSaved) {
      return TransferResult(success: false, message: 'Failed to update wallet');
    }

    final transactions = _localDataSource.getTransactions();
    transactions.add(transaction);
    final transactionsSaved = await _localDataSource.saveTransactions(
      transactions,
    );

    if (!transactionsSaved) {
      return TransferResult(
        success: false,
        message: 'Failed to save transaction',
      );
    }

    return TransferResult(
      success: true,
      message: 'Transfer successful',
      transaction: transaction,
    );
  }

  double calculateExchangeRate(String from, String to) {
    final fromRate = AppConstants.exchangeRates[from] ?? 1.0;
    final toRate = AppConstants.exchangeRates[to] ?? 1.0;
    return toRate / fromRate;
  }

  double convertCurrency(double amount, String from, String to) {
    final rate = calculateExchangeRate(from, to);
    return amount * rate;
  }
}

class TransferResult {
  final bool success;
  final String message;
  final TransactionModel? transaction;

  TransferResult({
    required this.success,
    required this.message,
    this.transaction,
  });
}
