import 'package:bloc/bloc.dart';
import 'package:fruiteforest/feature/auth/repository/auth_repository.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<SignUpEvent>(_signUp);
    on<SignInEvent>(_signIn);
    on<CheckAuthStatusEvent>(_checkAuthStatus);
    on<CreateProfileEvent>(_createProfile);
    on<LogoutEvent>(_logout);
  }

  Future<void> _signUp(SignUpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final response = await repository.signUp(
        email: event.email,
        password: event.password,
      );

      if (response.session != null) {
        final flow = await repository.resolveUserFlow();
        emit(AuthSuccess(flow));
      } else {
        emit(AuthError("Please check your email to confirm your account."));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _signIn(SignInEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await repository.signIn(email: event.email, password: event.password);
      final flow = await repository.resolveUserFlow();
      emit(AuthSuccess(flow));
    } catch (e) {
      emit(AuthError("Invalid email or password"));
    }
  }

  Future<void> _checkAuthStatus(
    CheckAuthStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    final flow = await repository.resolveUserFlow();
    emit(AuthSuccess(flow));
  }

  Future<void> _createProfile(
    CreateProfileEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await repository.createProfile(
        name: event.name,
        age: event.age,
        gender: event.gender,
        profession: event.profession,
        purpose: event.purpose,
      );
      emit(ProfileCreatedSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _logout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await repository.logout();
      emit(Unauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
