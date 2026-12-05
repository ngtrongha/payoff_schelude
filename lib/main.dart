import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/config/supabase_config.dart';
import 'core/repositories/repository_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  var supabaseReady = false;
  if (SupabaseConfig.isConfigured) {
    try {
      await Supabase.initialize(
        url: SupabaseConfig.supabaseUrl,
        publishableKey: SupabaseConfig.supabasePublishableKey,
      );
      supabaseReady = true;
    } catch (_) {
      // Offline or unreachable network falls back gracefully to Local Demo Mode.
      supabaseReady = false;
    }
  }

  final repositoryManager = RepositoryManager(
    prefs: prefs,
    supabaseReady: supabaseReady,
  );

  runApp(
    CarPayoffApp(
      repositoryManager: repositoryManager,
      prefs: prefs,
    ),
  );
}
