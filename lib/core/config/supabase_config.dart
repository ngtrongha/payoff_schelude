/// Supabase environment configuration for Car Payoff Tracker.
class SupabaseConfig {
  SupabaseConfig._();

  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://dykpohojdufyojyqskat.supabase.co',
  );

  static const String supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
    defaultValue: 'sb_publishable_HL5xDBK_d1DfmLvxihIErw_6Tv5d2bB',
  );

  static const bool useLocalDemo = bool.fromEnvironment(
    'USE_LOCAL_DEMO',
    defaultValue: false,
  );

  static bool get isConfigured =>
      !useLocalDemo &&
      supabaseUrl.isNotEmpty &&
      supabasePublishableKey.isNotEmpty;
}
