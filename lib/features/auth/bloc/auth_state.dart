import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/auth_gateway.dart';

part 'auth_state.freezed.dart';

enum AuthStatus { checking, unauthenticated, authenticated }

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.checking) AuthStatus status,
    AuthUser? user,
    @Default(false) bool isSubmitting,
    String? errorMessage,
    String? infoMessage,
  }) = _AuthState;
}
