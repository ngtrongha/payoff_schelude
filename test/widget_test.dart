import 'package:car_payoff_tracker/app.dart';
import 'package:car_payoff_tracker/core/repositories/local_demo_payoff_repository.dart';
import 'package:car_payoff_tracker/core/repositories/repository_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets(
    'CarPayoffApp renders Dashboard, Quick Log Savings sheet, Simulator, and Schedule',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(412 * 2, 915 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final demoRepo = LocalDemoPayoffRepository.inMemory(
        seedReferenceDate: DateTime(2026, 12, 5),
      );
      final repoManager = RepositoryManager(
        prefs: null,
        supabaseReady: false,
        overrideRepository: demoRepo,
      );

      await tester.pumpWidget(CarPayoffApp(repositoryManager: repoManager));
      await tester.pumpAndSettle();

      // Dashboard renders Hero Payoff Card and Savings Fund Card
      expect(find.byKey(const Key('hero_payoff_date')), findsOneWidget);
      expect(find.byKey(const Key('current_savings_balance')), findsOneWidget);
      expect(find.text('Quỹ để dành thanh toán 1 lần'), findsOneWidget);

      // Tap "+ Nạp thêm" to open Quick Log sheet on Savings tab
      await tester.tap(find.byKey(const Key('deposit_quick_button')));
      await tester.pumpAndSettle();
      expect(find.text('Quỹ để dành'), findsOneWidget);
      expect(find.text('Quỹ mới sau cập nhật'), findsOneWidget);

      // Tap "+10 tr" quick chip and save
      await tester.tap(find.text('+10 tr'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('save_savings_button')));
      await tester.pumpAndSettle();

      // Switch to Simulator tab
      await tester.tap(find.text('Mô phỏng'));
      await tester.pumpAndSettle();
      expect(find.text('Mô phỏng co giãn'), findsOneWidget);
      expect(find.byKey(const Key('sim_payoff_date')), findsOneWidget);

      // Switch to Schedule & Settings tab
      await tester.tap(find.text('Lịch & Cài đặt'));
      await tester.pumpAndSettle();
      expect(find.text('Lịch trả nợ'), findsOneWidget);
      expect(find.text('Cấu hình'), findsOneWidget);

      // Switch to Settings segment
      await tester.tap(find.text('Cấu hình'));
      await tester.pumpAndSettle();
      expect(find.text('Mốc lãi suất thả nổi'), findsOneWidget);
    },
  );
}
