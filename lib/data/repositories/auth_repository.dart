import '../datasources/local_data_source.dart';
import '../models/user_model.dart';
import '../../core/constants/app_constants.dart';
import '../models/wallet_model.dart';

class AuthRepository {
  final LocalDataSource _localDataSource;

  AuthRepository(this._localDataSource);

  Future<AuthResult> register({
    required String email,
    required String name,
    required String password,
  }) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Check if user already exists
    final existingUser = _localDataSource.getUser();
    if (existingUser != null && existingUser.email == email) {
      return AuthResult(
        success: false,
        message: 'User with this email already exists',
      );
    }

    // Create and save user
    final user = UserModel(email: email, name: name, password: password);
    final saved = await _localDataSource.saveUser(user);

    if (saved) {
      // Initialize wallet with default balance
      final wallet = WalletModel(
        balance: AppConstants.initialBalance,
        currency: AppConstants.usd,
      );
      await _localDataSource.saveWallet(wallet);

      return AuthResult(success: true, message: 'Registration successful');
    }

    return AuthResult(success: false, message: 'Failed to register user');
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    final user = _localDataSource.getUser();

    if (user == null) {
      return AuthResult(
        success: false,
        message: 'No user found. Please register first.',
      );
    }

    if (user.email != email || user.password != password) {
      return AuthResult(success: false, message: 'Invalid email or password');
    }

    return AuthResult(success: true, message: 'Login successful');
  }

  Future<bool> logout() async {
    return await _localDataSource.logout();
  }

  bool isLoggedIn() {
    return _localDataSource.isLoggedIn();
  }

  UserModel? getCurrentUser() {
    return _localDataSource.getUser();
  }
}

class AuthResult {
  final bool success;
  final String message;

  AuthResult({required this.success, required this.message});
}
