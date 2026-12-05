import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/auth_gateway.dart';

part 'auth_event.freezed.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.started() = _Started;
  const factory AuthEvent.userChanged(AuthUser? user) = _UserChanged;
  const factory AuthEvent.signInRequested({
    required String email,
    required String password,
  }) = _SignInRequested;
  const factory AuthEvent.signUpRequested({
    required String email,
    required String password,
  }) = _SignUpRequested;
  const factory AuthEvent.signOutRequested() = _SignOutRequested;
  const factory AuthEvent.clearMessages() = _ClearMessages;
}
