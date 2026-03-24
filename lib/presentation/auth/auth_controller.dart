import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/app_user.dart';
import '../../data/services/mock_auth_service.dart';

final mockAuthServiceProvider = Provider<MockAuthService>((ref) {
  return MockAuthService();
});

final authControllerProvider =
    StateNotifierProvider<AuthController, AuthSessionState>((ref) {
      return AuthController(ref.read(mockAuthServiceProvider));
    });

class AuthSessionState {
  const AuthSessionState({this.user, this.isLoading = false});

  final AppUser? user;
  final bool isLoading;

  bool get isAuthenticated => user != null;

  AuthSessionState copyWith({
    AppUser? user,
    bool? isLoading,
    bool clearUser = false,
  }) {
    return AuthSessionState(
      user: clearUser ? null : user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class AuthController extends StateNotifier<AuthSessionState> {
  AuthController(this._authService) : super(const AuthSessionState());

  final MockAuthService _authService;

  Future<void> signIn({required String email, required String password}) async {
    state = state.copyWith(isLoading: true);
    final user = await _authService.signIn(email: email, password: password);
    state = state.copyWith(user: user, isLoading: false);
  }

  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true);
    final user = await _authService.signUp(
      fullName: fullName,
      email: email,
      password: password,
    );
    state = state.copyWith(user: user, isLoading: false);
  }

  Future<void> sendPasswordReset(String email) async {
    state = state.copyWith(isLoading: true);
    try {
      await _authService.sendPasswordReset(email);
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void logout() {
    state = state.copyWith(clearUser: true);
  }
}
