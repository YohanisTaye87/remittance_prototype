import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/local_data_source.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/models/user_model.dart';

// Provider for SharedPreferences
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences not initialized');
});

// Provider for LocalDataSource
final localDataSourceProvider = Provider<LocalDataSource>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocalDataSource(prefs);
});

// Provider for AuthRepository
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final localDataSource = ref.watch(localDataSourceProvider);
  return AuthRepository(localDataSource);
});

// Auth State
class AuthState {
  final bool isLoggedIn;
  final UserModel? user;
  final bool isLoading;
  final String? errorMessage;

  AuthState({
    this.isLoggedIn = false,
    this.user,
    this.isLoading = false,
    this.errorMessage,
  });

  AuthState copyWith({
    bool? isLoggedIn,
    UserModel? user,
    bool? isLoading,
    String? errorMessage,
  }) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

// Auth StateNotifier
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;

  AuthNotifier(this._authRepository) : super(AuthState()) {
    _checkLoginStatus();
  }

  void _checkLoginStatus() {
    final isLoggedIn = _authRepository.isLoggedIn();
    if (isLoggedIn) {
      final user = _authRepository.getCurrentUser();
      state = state.copyWith(isLoggedIn: true, user: user);
    }
  }

  Future<void> register({
    required String email,
    required String name,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final result = await _authRepository.register(
      email: email,
      name: name,
      password: password,
    );

    if (result.success) {
      final user = _authRepository.getCurrentUser();
      state = state.copyWith(isLoggedIn: true, user: user, isLoading: false);
    } else {
      state = state.copyWith(isLoading: false, errorMessage: result.message);
    }
  }

  Future<void> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final result = await _authRepository.login(
      email: email,
      password: password,
    );

    if (result.success) {
      final user = _authRepository.getCurrentUser();
      state = state.copyWith(isLoggedIn: true, user: user, isLoading: false);
    } else {
      state = state.copyWith(isLoading: false, errorMessage: result.message);
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    state = AuthState();
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

// Auth Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return AuthNotifier(authRepository);
});
