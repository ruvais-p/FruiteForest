class HistoryItem {
  final String id;
  final String uid;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String category;
  final DateTime createdAt;

  HistoryItem({
    required this.id,
    required this.uid,
    required this.startedAt,
    this.endedAt,
    required this.category,
    required this.createdAt,
  });

  /// Calculate duration in minutes
  int get durationInMinutes {
    if (endedAt == null) return 0;
    return endedAt!.difference(startedAt).inMinutes;
  }

  /// Get formatted duration string (e.g., "30 minutes", "1 hour 15 minutes")
  String get formattedDuration {
    final minutes = durationInMinutes;
    if (minutes < 60) {
      return '$minutes minute${minutes != 1 ? 's' : ''}';
    }
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    if (remainingMinutes == 0) {
      return '$hours hour${hours != 1 ? 's' : ''}';
    }
    return '$hours hour${hours != 1 ? 's' : ''} $remainingMinutes minute${remainingMinutes != 1 ? 's' : ''}';
  }

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      id: json['id'],
      uid: json['uid'],
      startedAt: DateTime.parse(json['started_at']),
      endedAt: json['ended_at'] != null
          ? DateTime.parse(json['ended_at'])
          : null,
      category: json['category'] ?? 'Unknown',
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
