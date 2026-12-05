import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'local_demo_payoff_repository.dart';
import 'payoff_repository.dart';
import 'supabase_payoff_repository.dart';

/// Holds the active [PayoffRepository] and swaps seamlessly when Supabase auth
/// session changes between signed-in (cloud) and signed-out (local demo).
class RepositoryManager extends ChangeNotifier {
  RepositoryManager({
    required this._prefs,
    required this._supabaseReady,
    PayoffRepository? overrideRepository,
  }) {
    if (overrideRepository != null) {
      _repository = overrideRepository;
      return;
    }

    _repository = _createRepository();
    if (_supabaseReady) {
      _authSub = Supabase.instance.client.auth.onAuthStateChange.listen((_) {
        _swapRepository();
      });
    }
  }

  final SharedPreferences? _prefs;
  final bool _supabaseReady;
  StreamSubscription<AuthState>? _authSub;
  late PayoffRepository _repository;

  PayoffRepository get repository => _repository;
  bool get isSupabaseAvailable => _supabaseReady;
  User? get currentUser =>
      _supabaseReady ? Supabase.instance.client.auth.currentUser : null;

  PayoffRepository _createRepository() {
    if (_supabaseReady && Supabase.instance.client.auth.currentUser != null) {
      return SupabasePayoffRepository(Supabase.instance.client);
    }
    return LocalDemoPayoffRepository(prefs: _prefs);
  }

  void _swapRepository() {
    final shouldUseCloud =
        _supabaseReady && Supabase.instance.client.auth.currentUser != null;
    if (shouldUseCloud == _repository.isCloudSynced) return;

    final previous = _repository;
    _repository = _createRepository();
    unawaited(previous.dispose());
    notifyListeners();
  }

  @override
  void dispose() {
    _authSub?.cancel();
    unawaited(_repository.dispose());
    super.dispose();
  }
}
