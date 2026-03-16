part of 'state_bloc.dart';

@immutable
sealed class UserStateState {}

final class StateInitial extends UserStateState {}

final class StateLoaded extends UserStateState {
  final int stateLevel;
  final String stateImagePath;

  StateLoaded({
    required this.stateLevel,
    required this.stateImagePath,
  });
}

final class StateError extends UserStateState {
  final String message;
  StateError(this.message);
}
