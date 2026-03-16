import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  final SupabaseClient _client;
  AuthRepository(this._client);

  /// Sign up with email + password
  Future<void> signUp({
    required String email,
    required String password,
  }) async {
    await _client.auth.signUp(email: email, password: password);
  }

  /// Sign in with email + password
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    await _client.auth.signInWithPassword(email: email, password: password);
  }

  /// Determine user flow:
  /// 0 = not logged in → show welcome/login
  /// 1 = logged in but no profile → show profile setup
  /// 2 = logged in + profile exists → show home
  Future<int> resolveUserFlow() async {
    final session = _client.auth.currentSession;

    if (session == null) return 0;

    final uid = session.user.id;

    final response = await _client
        .from('profiles')
        .select('uid')
        .eq('uid', uid)
        .maybeSingle();

    if (response == null) return 1;

    return 2;
  }

  /// Create user profile with initial state values
  Future<void> createProfile({
    required String name,
    required int age,
    required String gender,
    required String profession,
    required String purpose,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception("User not logged in");

    final now = DateTime.now().toUtc().toIso8601String();

    await _client.from('profiles').insert({
      'uid': user.id,
      'email': user.email,
      'name': name,
      'age': age,
      'gender': gender,
      'profession': profession,
      'purpose': purpose,
      'state_level': 1,
      'last_login_at': now,
      'last_state_update_at': now,
    });
  }

  Future<void> logout() async {
    await _client.auth.signOut();
  }
}
