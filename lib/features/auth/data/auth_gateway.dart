import 'package:supabase_flutter/supabase_flutter.dart';

/// Authenticated user identity decoupled from Supabase SDK internals.
class AuthUser {
  const AuthUser({required this.id, required this.email});

  final String id;
  final String email;
}

/// Outcome returned by sign-in / sign-up operations.
class AuthResult {
  const AuthResult({
    this.user,
    this.requiresEmailConfirmation = false,
  });

  final AuthUser? user;
  final bool requiresEmailConfirmation;
}

/// Human-readable authentication failure message.
class AuthFailureException implements Exception {
  const AuthFailureException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Authentication gateway interface for [AuthBloc].
abstract class AuthGateway {
  AuthUser? get currentUser;
  Stream<AuthUser?> watchUser();

  Future<AuthResult> signIn({
    required String email,
    required String password,
  });

  Future<AuthResult> signUp({
    required String email,
    required String password,
  });

  Future<void> signOut();
}

/// Live Supabase authentication gateway.
class SupabaseAuthGateway implements AuthGateway {
  const SupabaseAuthGateway(this._client);

  final SupabaseClient _client;

  @override
  AuthUser? get currentUser {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    return AuthUser(id: user.id, email: user.email ?? '');
  }

  @override
  Stream<AuthUser?> watchUser() {
    return _client.auth.onAuthStateChange.map((event) {
      final user = event.session?.user;
      if (user == null) return null;
      return AuthUser(id: user.id, email: user.email ?? '');
    });
  }

  @override
  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      final user = response.user;
      return AuthResult(
        user: user == null
            ? null
            : AuthUser(id: user.id, email: user.email ?? email),
      );
    } on AuthException catch (e) {
      throw AuthFailureException(_translateError(e.message));
    } catch (e) {
      throw AuthFailureException('Không thể đăng nhập: $e');
    }
  }

  @override
  Future<AuthResult> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
      );
      final user = response.user;
      return AuthResult(
        user: response.session != null && user != null
            ? AuthUser(id: user.id, email: user.email ?? email)
            : null,
        requiresEmailConfirmation: response.session == null,
      );
    } on AuthException catch (e) {
      throw AuthFailureException(_translateError(e.message));
    } catch (e) {
      throw AuthFailureException('Không thể đăng ký: $e');
    }
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  String _translateError(String raw) {
    final lower = raw.toLowerCase();
    if (lower.contains('invalid login credentials')) {
      return 'Email hoặc mật khẩu không đúng.';
    }
    if (lower.contains('email not confirmed')) {
      return 'Tài khoản chưa xác nhận email. Vui lòng kiểm tra hộp thư.';
    }
    if (lower.contains('user already registered')) {
      return 'Email này đã được đăng ký trước đó.';
    }
    if (lower.contains('password should be at least')) {
      return 'Mật khẩu phải có ít nhất 6 ký tự.';
    }
    if (lower.contains('unable to validate email')) {
      return 'Định dạng email không hợp lệ.';
    }
    return raw;
  }
}
