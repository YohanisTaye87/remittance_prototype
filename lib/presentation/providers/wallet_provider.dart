import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/wallet_repository.dart';
import '../../data/models/wallet_model.dart';
import '../../data/models/transaction_model.dart';
import 'auth_provider.dart';

// Provider for WalletRepository
final walletRepositoryProvider = Provider<WalletRepository>((ref) {
  final localDataSource = ref.watch(localDataSourceProvider);
  return WalletRepository(localDataSource);
});

// Wallet State
class WalletState {
  final WalletModel? wallet;
  final List<TransactionModel> transactions;
  final bool isLoading;
  final String? errorMessage;

  WalletState({
    this.wallet,
    this.transactions = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  WalletState copyWith({
    WalletModel? wallet,
    List<TransactionModel>? transactions,
    bool? isLoading,
    String? errorMessage,
  }) {
    return WalletState(
      wallet: wallet ?? this.wallet,
      transactions: transactions ?? this.transactions,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

// Wallet StateNotifier
class WalletNotifier extends StateNotifier<WalletState> {
  final WalletRepository _walletRepository;

  WalletNotifier(this._walletRepository) : super(WalletState()) {
    _loadWalletData();
  }

  void _loadWalletData() {
    final wallet = _walletRepository.getWallet();
    final transactions = _walletRepository.getTransactions();
    state = state.copyWith(wallet: wallet, transactions: transactions);
  }

  Future<void> sendMoney({
    required String recipientName,
    required String recipientEmail,
    required String recipientBank,
    required String recipientAccount,
    required double amount,
    required String currency,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final result = await _walletRepository.sendMoney(
      recipientName: recipientName,
      recipientEmail: recipientEmail,
      recipientBank: recipientBank,
      recipientAccount: recipientAccount,
      amount: amount,
      currency: currency,
    );

    if (result.success) {
      _loadWalletData();
      state = state.copyWith(isLoading: false);
    } else {
      state = state.copyWith(isLoading: false, errorMessage: result.message);
    }
  }

  void refresh() {
    _loadWalletData();
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

// Wallet Provider
final walletProvider = StateNotifierProvider<WalletNotifier, WalletState>((
  ref,
) {
  final walletRepository = ref.watch(walletRepositoryProvider);
  return WalletNotifier(walletRepository);
});
