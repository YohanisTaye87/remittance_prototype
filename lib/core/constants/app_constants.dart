class AppConstants {
  // Shared Preferences Keys
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUserEmail = 'user_email';
  static const String keyUserName = 'user_name';
  static const String keyWalletBalance = 'wallet_balance';
  static const String keyTransactions = 'transactions';
  static const String keyThemeMode = 'theme_mode';

  // Currency codes
  static const String usd = 'USD';
  static const String eur = 'EUR';
  static const String gbp = 'GBP';
  static const String birr = 'ETB';

  // Initial balance
  static const double initialBalance = 10000.0;

  // Mock exchange rates (base: USD)
  static const Map<String, double> exchangeRates = {
    'USD': 1.0,
    'EUR': 0.92,
    'GBP': 0.79,
    'ETB': 125.0,
  };

  // Validation
  static const int minPasswordLength = 6;
  
  // Bank List
  static const List<String> banks = [
    'Commercial Bank of Ethiopia',
    'Awash Bank',
    'Bank of Abyssinia',
    'Dashen Bank',
    'Cooperative Bank of Oromia',
    'Nib International Bank',
    'Wegagen Bank',
    'United Bank',
    'Berhan Bank',
    'Bunna International Bank',
    'Abay Bank',
    'Other',
  ];
}
