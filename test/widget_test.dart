import 'package:car_payoff_tracker/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/fake_auth_gateway.dart';
import 'helpers/fake_payoff_repository.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets(
    'Full real flow: Auth -> 3-step Loan Setup -> Dashboard -> Quick Log -> Simulator -> Settings',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(412 * 2, 915 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final authGateway = FakeAuthGateway();
      final repo = FakePayoffRepository(initialBundle: null);

      await tester.pumpWidget(
        CarPayoffApp(authGateway: authGateway, repository: repo),
      );
      await tester.pumpAndSettle();

      // 1. Starts on AuthPage
      expect(find.text('Sạch Nợ Xe'), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('auth_email_field')),
        'driver@example.com',
      );
      await tester.enterText(
        find.byKey(const Key('auth_password_field')),
        'secret123',
      );
      await tester.tap(find.byKey(const Key('auth_submit_button')));
      await tester.pumpAndSettle();

      // 2. Empty account routes to LoanSetupPage wizard
      expect(find.text('Thiết lập cơ số nợ'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('setup_vehicle_name')),
        'VF 5 Plus',
      );
      await tester.enterText(
        find.byKey(const Key('setup_principal')),
        '300000000',
      );
      await tester.enterText(
        find.byKey(const Key('setup_term_months')),
        '60',
      );
      await tester.enterText(
        find.byKey(const Key('setup_initial_savings')),
        '15000000',
      );
      await tester.enterText(
        find.byKey(const Key('setup_expected_income')),
        '20000000',
      );
      await tester.tap(find.byKey(const Key('setup_next_button')));
      await tester.pumpAndSettle();

      // Step 1: Rate milestone
      await tester.enterText(
        find.byKey(const Key('setup_rate_value_0')),
        '9.5',
      );
      await tester.tap(find.byKey(const Key('setup_next_button')));
      await tester.pumpAndSettle();

      // Step 2: Submit initial loan setup
      await tester.tap(find.byKey(const Key('setup_submit_button')));
      await tester.pumpAndSettle();

      // 3. Lands on Dashboard displaying the user's real loan & savings balance
      expect(find.text('VF 5 Plus'), findsOneWidget);
      expect(find.byKey(const Key('hero_payoff_date')), findsOneWidget);
      expect(find.text('15.000.000 ₫'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Hoạt động gần đây'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Hoạt động gần đây'), findsOneWidget);

      // 4. Quick Log deposit updates Dashboard balance immediately
      await tester.scrollUntilVisible(
        find.byKey(const Key('deposit_quick_button')),
        -300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.byKey(const Key('deposit_quick_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('deposit_quick_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('+10 tr'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('save_savings_button')));
      await tester.pumpAndSettle();
      expect(find.text('25.000.000 ₫'), findsOneWidget);

      // 5. Switch to Simulator tab
      await tester.tap(find.text('Mô phỏng'));
      await tester.pumpAndSettle();
      expect(find.text('Mô phỏng co giãn'), findsOneWidget);
      expect(find.byKey(const Key('sim_payoff_date')), findsOneWidget);

      // 6. Switch to Schedule & Settings tab
      await tester.tap(find.text('Lịch & Cài đặt'));
      await tester.pumpAndSettle();
      expect(find.text('Lịch trả nợ'), findsOneWidget);
      await tester.tap(find.text('Cấu hình'));
      await tester.pumpAndSettle();
      expect(find.text('Mốc lãi suất thả nổi'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.byKey(const Key('settings_sign_out_button')),
        300,
        scrollable: find
            .ancestor(
              of: find.text('Mốc lãi suất thả nổi'),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(find.byKey(const Key('settings_sign_out_button')), findsOneWidget);
    },
  );
}
