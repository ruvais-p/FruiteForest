import 'package:fruiteforest/feature/history_page/model/history_item_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HistoryRepository {
  final SupabaseClient _client = Supabase.instance.client;

  /// Fetch activity log history for the current user
  Future<List<HistoryItem>> fetchActivityHistory() async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    // Query activity_log table for the current user
    final response = await _client
        .from('activity_log')
        .select('id, uid, started_at, ended_at, category, created_at')
        .eq('uid', user.id)
        .order('created_at', ascending: false);

    return (response as List).map((e) => HistoryItem.fromJson(e)).toList();
  }

  /// Calculate total time spent in minutes from activity history
  Future<int> getTotalTimeSpent() async {
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    // Fetch all completed activities (where ended_at is not null)
    final response = await _client
        .from('activity_log')
        .select('started_at, ended_at')
        .eq('uid', user.id)
        .not('ended_at', 'is', null);

    // Sum up all durations in minutes
    int totalMinutes = 0;
    for (var activity in response as List) {
      if (activity['started_at'] != null && activity['ended_at'] != null) {
        final startedAt = DateTime.parse(activity['started_at']);
        final endedAt = DateTime.parse(activity['ended_at']);
        totalMinutes += endedAt.difference(startedAt).inMinutes;
      }
    }
    return totalMinutes;
  }
}
