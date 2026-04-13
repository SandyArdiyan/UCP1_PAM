part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginSubmitted extends AuthEvent {
  final String nim;
  final String kelas;

  LoginSubmitted({required this.email, required this.password});

  @override
  List<Object?> get props => [nim, kelas];
}

class RegisterSubmitted extends AuthEvent {
  final String username;
  final String nim;
  final String kelas;

  RegisterSubmitted({
    required this.username,
    required this.nim,
    required this.kelas,
  });

  @override
  List<Object?> get props => [username, nim, kelas];
}

class LogoutRequested extends AuthEvent {}