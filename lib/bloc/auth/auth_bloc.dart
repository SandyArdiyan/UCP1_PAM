import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {

    on<LoginSubmitted>(_onLoginSubmitted);
    on<RegisterSubmitted>(_onRegisterSubmitted);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginSubmitted(LoginSubmitted event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));

    if (event.Nim.isNotEmpty && event.Kelas.isNotEmpty) {
      emit(AuthAuthenticated(nim: event.nim));
    } else {
      emit(AuthError(message: 'Nama dan Nim salah'));
    }
  }

  Future<void> _onRegisterSubmitted(
    RegisterSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));

    if (event.isNotEmpty && event.password.isNotEmpty && event.name.isNotEmpty) {
      emit(AuthRegistered());
    } else {
      emit(AuthError(message: 'Semua field harus diisi'));
    }
  }

  void _onLogoutRequested(
    LogoutRequested event, Emitter<AuthState> emit
  ) {
    emit(AuthUnauthenticated());
  }
}