part of 'state_bloc.dart';

@immutable
sealed class StateEvent {}

final class LoadState extends StateEvent {}
