import 'package:bloc/bloc.dart';
import 'package:fruiteforest/feature/homepage/repository/state_repository.dart';
import 'package:meta/meta.dart';

part 'state_event.dart';
part 'state_state.dart';

class StateBloc extends Bloc<StateEvent, UserStateState> {
  final StateRepository _repository;

  StateBloc(this._repository) : super(StateInitial()) {
    on<LoadState>(_onLoadState);
  }

  Future<void> _onLoadState(
    LoadState event,
    Emitter<UserStateState> emit,
  ) async {
    try {
      final data = await _repository.fetchUserState();

      if (data == null) {
        emit(StateLoaded(
          stateLevel: 1,
          stateImagePath: _repository.getStateImagePath(1),
        ));
        return;
      }

      final currentState = (data['state_level'] as int?) ?? 1;

      final lastLoginAt = data['last_login_at'] != null
          ? DateTime.parse(data['last_login_at'] as String)
          : null;

      final lastStateUpdateAt = data['last_state_update_at'] != null
          ? DateTime.parse(data['last_state_update_at'] as String)
          : null;

      // Compute new state with progression + penalty
      final result = _repository.computeStateProgression(
        currentState: currentState,
        lastLoginAt: lastLoginAt,
        lastStateUpdateAt: lastStateUpdateAt,
      );

      final now = DateTime.now().toUtc();

      // If penalty was applied, also deduct points
      if (result.penaltyApplied) {
        await _repository.deductPoints(StateRepository.penaltyPointsDeduction);
      }

      // Update DB with new state + timestamps
      await _repository.updateUserState(
        stateLevel: result.newState,
        lastStateUpdateAt: now,
      );
      await _repository.updateLastLogin();

      emit(StateLoaded(
        stateLevel: result.newState,
        stateImagePath: _repository.getStateImagePath(result.newState),
      ));
    } catch (e) {
      emit(StateError(e.toString()));
    }
  }
}
