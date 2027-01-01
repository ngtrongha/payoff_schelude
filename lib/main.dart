import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/config/supabase_config.dart';
import 'core/repositories/supabase_payoff_repository.dart';
import 'core/services/app_update_service.dart';
import 'features/auth/data/auth_gateway.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  await Supabase.initialize(
    url: SupabaseConfig.supabaseUrl,
    publishableKey: SupabaseConfig.supabasePublishableKey,
  );

  final client = Supabase.instance.client;
  final authGateway = SupabaseAuthGateway(client);
  final repository = SupabasePayoffRepository(client);

  runApp(
    CarPayoffApp(
      authGateway: authGateway,
      repository: repository,
      prefs: prefs,
      updateService: AppUpdateService(prefs: prefs),
    ),
  );
}
