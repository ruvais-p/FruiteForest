import 'dart:math';
import 'package:supabase_flutter/supabase_flutter.dart';

class StateRepository {
  SupabaseClient get _client => Supabase.instance.client;

  /// Fixed points deducted per inactivity penalty
  static const int penaltyPointsDeduction = 50;

  /// Fetch user state data from profiles table
  Future<Map<String, dynamic>?> fetchUserState() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;

    final response = await _client
        .from('profiles')
        .select('state_level, last_login_at, last_state_update_at')
        .eq('uid', user.id)
        .maybeSingle();

    return response;
  }

  /// Update state level and last_state_update_at in profiles
  Future<void> updateUserState({
    required int stateLevel,
    required DateTime lastStateUpdateAt,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client.from('profiles').update({
      'state_level': stateLevel,
      'last_state_update_at': lastStateUpdateAt.toUtc().toIso8601String(),
    }).eq('uid', user.id);
  }

  /// Update last_login_at timestamp
  Future<void> updateLastLogin() async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client.from('profiles').update({
      'last_login_at': DateTime.now().toUtc().toIso8601String(),
    }).eq('uid', user.id);
  }

  /// Deduct points from the points table (never below 0)
  Future<void> deductPoints(int amount) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    // Fetch current points
    final row = await _client
        .from('points')
        .select('point')
        .eq('uid', user.id)
        .maybeSingle();

    if (row == null) return;

    final currentPoints = (row['point'] as int?) ?? 0;
    final newPoints = max(0, currentPoints - amount);

    await _client
        .from('points')
        .update({'point': newPoints})
        .eq('uid', user.id);
  }

  /// Compute state progression and inactivity penalty.
  /// Returns a record with the new state level and whether a penalty was applied.
  ({int newState, bool penaltyApplied}) computeStateProgression({
    required int currentState,
    required DateTime? lastLoginAt,
    required DateTime? lastStateUpdateAt,
  }) {
    final now = DateTime.now().toUtc();
    int newState = currentState;
    bool penaltyApplied = false;

    // 1. Inactivity Penalty: if >10 days since last login, decrease state by 1
    if (lastLoginAt != null) {
      final daysSinceLastLogin = now.difference(lastLoginAt.toUtc()).inDays;
      if (daysSinceLastLogin > 10) {
        newState = (newState - 1).clamp(1, 20);
        penaltyApplied = true;
      }
    }

    // 2. Time-based progression: +1 state per 30-minute interval
    if (lastStateUpdateAt != null) {
      final elapsed = now.difference(lastStateUpdateAt.toUtc());
      final intervals = elapsed.inMinutes ~/ 30;
      if (intervals > 0) {
        newState = (newState + intervals).clamp(1, 20);
      }
    }

    return (newState: newState, penaltyApplied: penaltyApplied);
  }

  /// Get the asset path for a given state level
  String getStateImagePath(int stateLevel) {
    final clamped = stateLevel.clamp(1, 20);
    return 'assets/state_images/state_$clamped.svg';
  }
}
