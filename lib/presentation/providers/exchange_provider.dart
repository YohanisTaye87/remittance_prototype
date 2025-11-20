import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/wallet_repository.dart';
import '../../core/constants/app_constants.dart';
import 'wallet_provider.dart';

// Exchange State
class ExchangeState {
  final String fromCurrency;
  final String toCurrency;
  final double amount;
  final double convertedAmount;

  ExchangeState({
    this.fromCurrency = AppConstants.usd,
    this.toCurrency = AppConstants.eur,
    this.amount = 0.0,
    this.convertedAmount = 0.0,
  });

  ExchangeState copyWith({
    String? fromCurrency,
    String? toCurrency,
    double? amount,
    double? convertedAmount,
  }) {
    return ExchangeState(
      fromCurrency: fromCurrency ?? this.fromCurrency,
      toCurrency: toCurrency ?? this.toCurrency,
      amount: amount ?? this.amount,
      convertedAmount: convertedAmount ?? this.convertedAmount,
    );
  }
}

// Exchange StateNotifier
class ExchangeNotifier extends StateNotifier<ExchangeState> {
  final WalletRepository _walletRepository;

  ExchangeNotifier(this._walletRepository) : super(ExchangeState());

  void setFromCurrency(String currency) {
    state = state.copyWith(fromCurrency: currency);
    _calculateConversion();
  }

  void setToCurrency(String currency) {
    state = state.copyWith(toCurrency: currency);
    _calculateConversion();
  }

  void setAmount(double amount) {
    state = state.copyWith(amount: amount);
    _calculateConversion();
  }

  void _calculateConversion() {
    final converted = _walletRepository.convertCurrency(
      state.amount,
      state.fromCurrency,
      state.toCurrency,
    );
    state = state.copyWith(convertedAmount: converted);
  }

  void swapCurrencies() {
    final temp = state.fromCurrency;
    state = state.copyWith(fromCurrency: state.toCurrency, toCurrency: temp);
    _calculateConversion();
  }
}

// Exchange Provider
final exchangeProvider = StateNotifierProvider<ExchangeNotifier, ExchangeState>(
  (ref) {
    final walletRepository = ref.watch(walletRepositoryProvider);
    return ExchangeNotifier(walletRepository);
  },
);
