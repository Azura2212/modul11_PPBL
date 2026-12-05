import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final ApiService _api;
  static const String _tokenKey = 'anpundung_auth_token';

  AuthCubit(this._api) : super(const AuthInitial());

  String? get currentToken {
    final s = state;
    return s is AuthAuthenticated ? s.token : null;
  }

  Future<void> checkSession() async {
    emit(const AuthLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(_tokenKey);
      if (token == null || token.isEmpty) {
        emit(const AuthUnauthenticated());
        return;
      }
      final user = await _api.me(token);
      emit(AuthAuthenticated(user: user, token: token));
    } catch (e) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_tokenKey);
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    try {
      final res = await _api.login(email: email, password: password);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, res.token);
      emit(AuthAuthenticated(user: res.user, token: res.token));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(const AuthLoading());
    try {
      final res = await _api.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, res.token);
      emit(AuthAuthenticated(user: res.user, token: res.token));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> logout() async {
    final token = currentToken;
    emit(const AuthLoading());
    try {
      if (token != null && token.isNotEmpty) {
        await _api.logout(token);
      }
    } catch (_) {
      // Tetap hapus sesi lokal meski server tidak merespons
    } finally {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_tokenKey);
      emit(const AuthUnauthenticated(message: 'Berhasil logout.'));
    }
  }
}
