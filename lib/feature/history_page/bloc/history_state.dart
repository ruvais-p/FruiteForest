part of 'history_bloc.dart';

@immutable
sealed class HistoryState {}

class HistoryInitial extends HistoryState {}

class HistoryLoading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<HistoryItem> items;
  final int totalTimeSpent;

  HistoryLoaded({required this.items, required this.totalTimeSpent});
}

class HistoryError extends HistoryState {
  final String message;
  HistoryError(this.message);
}
