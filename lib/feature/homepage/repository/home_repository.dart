import 'dart:async';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeRepository {
  SupabaseClient get _client => Supabase.instance.client;

  Future<void> updateLastActive() async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client
        .from('profiles')
        .update({'last_active_at': DateTime.now().toUtc().toIso8601String()})
        .eq('uid', user.id);
  }

  /// Points stream — polls every 10 s via regular select (no Realtime needed)
  Stream<int> pointsStream() {
    final user = _client.auth.currentUser;
    if (user == null) return const Stream.empty();

    late StreamController<int> controller;
    Timer? timer;

    Future<void> fetch() async {
      try {
        final rows = await _client
            .from('points')
            .select('point')
            .eq('uid', user.id)
            .limit(1);
        final value = (rows as List).isNotEmpty
            ? ((rows.first as Map)['point'] as int? ?? 0)
            : 0;
        if (!controller.isClosed) controller.add(value);
      } catch (_) {
        // Silently skip failed polls; last known value stays visible
      }
    }

    controller = StreamController<int>(
      onListen: () {
        fetch(); // immediate first fetch
        timer = Timer.periodic(const Duration(seconds: 10), (_) => fetch());
      },
      onCancel: () {
        timer?.cancel();
        controller.close();
      },
    );

    return controller.stream;
  }

  Future<void> insertActivityLog({
    required DateTime startedAt,
    required DateTime endedAt,
    required String category,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    await _client.from('activity_log').insert({
      'uid': user.id,
      'started_at': startedAt.toIso8601String(),
      'ended_at': endedAt.toIso8601String(),
      'category': category,
    });
  }
}
