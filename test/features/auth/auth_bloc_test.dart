import 'package:car_payoff_tracker/features/auth/bloc/auth_bloc.dart';
import 'package:car_payoff_tracker/features/auth/bloc/auth_event.dart';
import 'package:car_payoff_tracker/features/auth/bloc/auth_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_auth_gateway.dart';
import '../../helpers/fake_payoff_repository.dart';

void main() {
  group('AuthBloc', () {
    test('starts unauthenticated, signs in, and clears cache on sign out',
        () async {
      final authGateway = FakeAuthGateway();
      final repo = FakePayoffRepository(initialBundle: buildTestLoanBundle());
      final bloc = AuthBloc(authGateway: authGateway, repository: repo);

      bloc.add(const AuthEvent.started());
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.status, AuthStatus.unauthenticated);

      bloc.add(
        const AuthEvent.signInRequested(
          email: 'driver@example.com',
          password: 'wrongpass',
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.status, AuthStatus.unauthenticated);
      expect(bloc.state.errorMessage, isNotNull);

      bloc.add(
        const AuthEvent.signInRequested(
          email: 'driver@example.com',
          password: 'secret123',
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.status, AuthStatus.authenticated);
      expect(bloc.state.user?.email, 'driver@example.com');

      bloc.add(const AuthEvent.signOutRequested());
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.status, AuthStatus.unauthenticated);
      expect(repo.clearCacheCalled, isTrue);

      await bloc.close();
      await authGateway.dispose();
      await repo.dispose();
    });

    test('shows confirmation notice when signUp requires email confirmation',
        () async {
      final authGateway = FakeAuthGateway(requireEmailConfirm: true);
      final repo = FakePayoffRepository();
      final bloc = AuthBloc(authGateway: authGateway, repository: repo);

      bloc.add(const AuthEvent.started());
      await Future<void>.delayed(const Duration(milliseconds: 20));

      bloc.add(
        const AuthEvent.signUpRequested(
          email: 'new@example.com',
          password: 'password123',
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.status, AuthStatus.unauthenticated);
      expect(bloc.state.infoMessage, isNotNull);

      await bloc.close();
      await authGateway.dispose();
      await repo.dispose();
    });
  });
}
