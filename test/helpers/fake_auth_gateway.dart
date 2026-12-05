import 'dart:async';

import 'package:car_payoff_tracker/features/auth/data/auth_gateway.dart';

/// Test double for [AuthGateway] strictly scoped to `test/`.
class FakeAuthGateway implements AuthGateway {
  FakeAuthGateway({AuthUser? initialUser, this.requireEmailConfirm = false})
    : _currentUser = initialUser;

  final bool requireEmailConfirm;
  final StreamController<AuthUser?> _controller =
      StreamController<AuthUser?>.broadcast();

  AuthUser? _currentUser;

  @override
  AuthUser? get currentUser => _currentUser;

  @override
  Stream<AuthUser?> watchUser() => _controller.stream;

  @override
  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    if (password == 'wrongpass') {
      throw const AuthFailureException('Email hoặc mật khẩu không đúng.');
    }
    _currentUser = AuthUser(id: 'user-1', email: email);
    _controller.add(_currentUser);
    return AuthResult(user: _currentUser);
  }

  @override
  Future<AuthResult> signUp({
    required String email,
    required String password,
  }) async {
    if (requireEmailConfirm) {
      return const AuthResult(requiresEmailConfirmation: true);
    }
    _currentUser = AuthUser(id: 'user-1', email: email);
    _controller.add(_currentUser);
    return AuthResult(user: _currentUser);
  }

  @override
  Future<void> signOut() async {
    _currentUser = null;
    _controller.add(null);
  }

  Future<void> dispose() async {
    await _controller.close();
  }
}
