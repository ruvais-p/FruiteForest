part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class SignUpEvent extends AuthEvent {
  final String email;
  final String password;
  SignUpEvent({required this.email, required this.password});
}

final class SignInEvent extends AuthEvent {
  final String email;
  final String password;
  SignInEvent({required this.email, required this.password});
}

final class CheckAuthStatusEvent extends AuthEvent {}

final class CreateProfileEvent extends AuthEvent {
  final String name;
  final int age;
  final String gender;
  final String profession;
  final String purpose;

  CreateProfileEvent({
    required this.name,
    required this.age,
    required this.gender,
    required this.profession,
    required this.purpose,
  });
}

final class LogoutEvent extends AuthEvent {}
