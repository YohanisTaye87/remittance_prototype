import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';
import '../models/wallet_model.dart';
import '../../core/constants/app_constants.dart';

class LocalDataSource {
  final SharedPreferences _prefs;

  LocalDataSource(this._prefs);

  // Authentication
  Future<bool> saveUser(UserModel user) async {
    try {
      await _prefs.setString(keyUserEmail, user.email);
      await _prefs.setString(keyUserName, user.name);
      await _prefs.setString('user_password', user.password);
      await _prefs.setBool(keyIsLoggedIn, true);
      return true;
    } catch (e) {
      return false;
    }
  }

  UserModel? getUser() {
    final email = _prefs.getString(keyUserEmail);
    final name = _prefs.getString(keyUserName);
    final password = _prefs.getString('user_password');

    if (email != null && name != null && password != null) {
      return UserModel(email: email, name: name, password: password);
    }
    return null;
  }

  bool isLoggedIn() {
    return _prefs.getBool(keyIsLoggedIn) ?? false;
  }

  Future<bool> logout() async {
    return await _prefs.setBool(keyIsLoggedIn, false);
  }

  // Wallet
  Future<bool> saveWallet(WalletModel wallet) async {
    try {
      final json = jsonEncode(wallet.toJson());
      return await _prefs.setString(keyWalletBalance, json);
    } catch (e) {
      return false;
    }
  }

  WalletModel? getWallet() {
    final json = _prefs.getString(keyWalletBalance);
    if (json != null) {
      return WalletModel.fromJson(jsonDecode(json));
    }
    return null;
  }

  // Transactions
  Future<bool> saveTransactions(List<TransactionModel> transactions) async {
    try {
      final jsonList = transactions.map((t) => t.toJson()).toList();
      final json = jsonEncode(jsonList);
      return await _prefs.setString(keyTransactions, json);
    } catch (e) {
      return false;
    }
  }

  List<TransactionModel> getTransactions() {
    final json = _prefs.getString(keyTransactions);
    if (json != null) {
      final List<dynamic> jsonList = jsonDecode(json);
      return jsonList.map((j) => TransactionModel.fromJson(j)).toList();
    }
    return [];
  }

  // Theme
  Future<bool> saveThemeMode(bool isDark) async {
    return await _prefs.setBool(keyThemeMode, isDark);
  }

  bool getThemeMode() {
    return _prefs.getBool(keyThemeMode) ?? false;
  }

  // Constants
  static const keyUserEmail = AppConstants.keyUserEmail;
  static const keyUserName = AppConstants.keyUserName;
  static const keyIsLoggedIn = AppConstants.keyIsLoggedIn;
  static const keyWalletBalance = AppConstants.keyWalletBalance;
  static const keyTransactions = AppConstants.keyTransactions;
  static const keyThemeMode = AppConstants.keyThemeMode;
}
