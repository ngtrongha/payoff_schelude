import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/repositories/payoff_repository.dart';
import '../data/auth_gateway.dart';
import 'auth_event.dart';
import 'auth_state.dart';

/// BLoC managing user authentication session with Supabase Auth.
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required this._authGateway,
    required this._repository,
  }) : super(const AuthState()) {
    on<AuthEvent>(_onEvent);
    _authSub = _authGateway.watchUser().listen(
      (user) => add(AuthEvent.userChanged(user)),
    );
  }

  final AuthGateway _authGateway;
  final PayoffRepository _repository;
  StreamSubscription<AuthUser?>? _authSub;

  Future<void> _onEvent(AuthEvent event, Emitter<AuthState> emit) async {
    await event.when(
      started: () async {
        final user = _authGateway.currentUser;
        if (user == null) {
          emit(
            state.copyWith(
              status: AuthStatus.unauthenticated,
              user: null,
              errorMessage: null,
              infoMessage: null,
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: AuthStatus.authenticated,
              user: user,
              errorMessage: null,
              infoMessage: null,
            ),
          );
        }
      },
      userChanged: (user) async {
        if (user == null) {
          _repository.clearCache();
          emit(
            state.copyWith(
              status: AuthStatus.unauthenticated,
              user: null,
              isSubmitting: false,
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: AuthStatus.authenticated,
              user: user,
              isSubmitting: false,
              errorMessage: null,
              infoMessage: null,
            ),
          );
        }
      },
      signInRequested: (email, password) async {
        final trimmedEmail = email.trim();
        if (trimmedEmail.isEmpty || password.length < 6) {
          emit(
            state.copyWith(
              errorMessage: 'Nhập email hợp lệ và mật khẩu tối thiểu 6 ký tự.',
              infoMessage: null,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            isSubmitting: true,
            errorMessage: null,
            infoMessage: null,
          ),
        );
        try {
          final result = await _authGateway.signIn(
            email: trimmedEmail,
            password: password,
          );
          if (result.user != null) {
            emit(
              state.copyWith(
                status: AuthStatus.authenticated,
                user: result.user,
                isSubmitting: false,
              ),
            );
          } else {
            emit(state.copyWith(isSubmitting: false));
          }
        } on AuthFailureException catch (e) {
          emit(
            state.copyWith(
              isSubmitting: false,
              errorMessage: e.message,
            ),
          );
        } catch (e) {
          emit(
            state.copyWith(
              isSubmitting: false,
              errorMessage: 'Không thể đăng nhập: $e',
            ),
          );
        }
      },
      signUpRequested: (email, password) async {
        final trimmedEmail = email.trim();
        if (trimmedEmail.isEmpty || password.length < 6) {
          emit(
            state.copyWith(
              errorMessage: 'Nhập email hợp lệ và mật khẩu tối thiểu 6 ký tự.',
              infoMessage: null,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            isSubmitting: true,
            errorMessage: null,
            infoMessage: null,
          ),
        );
        try {
          final result = await _authGateway.signUp(
            email: trimmedEmail,
            password: password,
          );
          if (result.user != null) {
            emit(
              state.copyWith(
                status: AuthStatus.authenticated,
                user: result.user,
                isSubmitting: false,
              ),
            );
          } else if (result.requiresEmailConfirmation) {
            emit(
              state.copyWith(
                isSubmitting: false,
                infoMessage:
                    'Đã tạo tài khoản. Vui lòng mở email để xác nhận trước khi đăng nhập.',
              ),
            );
          } else {
            emit(state.copyWith(isSubmitting: false));
          }
        } on AuthFailureException catch (e) {
          emit(
            state.copyWith(
              isSubmitting: false,
              errorMessage: e.message,
            ),
          );
        } catch (e) {
          emit(
            state.copyWith(
              isSubmitting: false,
              errorMessage: 'Không thể đăng ký: $e',
            ),
          );
        }
      },
      signOutRequested: () async {
        _repository.clearCache();
        await _authGateway.signOut();
        emit(
          const AuthState(status: AuthStatus.unauthenticated),
        );
      },
      clearMessages: () async {
        emit(state.copyWith(errorMessage: null, infoMessage: null));
      },
    );
  }

  @override
  Future<void> close() async {
    await _authSub?.cancel();
    return super.close();
  }
}
