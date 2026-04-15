import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../models/user_model.dart';
import '../../../data/repositories/auth_repository.dart';

// ─── Events ───────────────────────────────────────────────────────────────────
abstract class AuthEvent extends Equatable {
  @override List<Object?> get props => [];
}

class AuthCheckStatusEvent extends AuthEvent {}

class AuthLoginEvent extends AuthEvent {
  final String email, password;
  AuthLoginEvent(this.email, this.password);
  @override List<Object?> get props => [email, password];
}

class AuthRegisterEvent extends AuthEvent {
  final String email, password, fullName;
  AuthRegisterEvent(this.email, this.password, this.fullName);
  @override List<Object?> get props => [email, password, fullName];
}

class AuthLogoutEvent extends AuthEvent {}

// ─── States ───────────────────────────────────────────────────────────────────
abstract class AuthState extends Equatable {
  @override List<Object?> get props => [];
}

class AuthInitialState   extends AuthState {}
class AuthLoadingState   extends AuthState {}
class AuthUnauthenticatedState extends AuthState {
  final String? message;
  AuthUnauthenticatedState([this.message]);
  @override List<Object?> get props => [message];
}

class AuthAuthenticatedState extends AuthState {
  final UserModel user;
  AuthAuthenticatedState(this.user);
  @override List<Object?> get props => [user];
}

class AuthErrorState extends AuthState {
  final String message;
  AuthErrorState(this.message);
  @override List<Object?> get props => [message];
}

// ─── BLoC ─────────────────────────────────────────────────────────────────────
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repo;

  AuthBloc(this._repo) : super(AuthInitialState()) {
    on<AuthCheckStatusEvent>(_onCheckStatus);
    on<AuthLoginEvent>(_onLogin);
    on<AuthRegisterEvent>(_onRegister);
    on<AuthLogoutEvent>(_onLogout);
  }

  Future<void> _onCheckStatus(AuthCheckStatusEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    try {
      final user = await _repo.getCurrentUser();
      if (user != null) {
        emit(AuthAuthenticatedState(user));
      } else {
        emit(AuthUnauthenticatedState());
      }
    } catch (_) {
      emit(AuthUnauthenticatedState());
    }
  }

  Future<void> _onLogin(AuthLoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    try {
      final user = await _repo.signIn(email: event.email, password: event.password);
      emit(AuthAuthenticatedState(user));
    } catch (e) {
      emit(AuthErrorState(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onRegister(AuthRegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    try {
      final user = await _repo.signUp(
        email: event.email,
        password: event.password,
        fullName: event.fullName,
      );
      emit(AuthAuthenticatedState(user));
    } catch (e) {
      emit(AuthErrorState(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onLogout(AuthLogoutEvent event, Emitter<AuthState> emit) async {
    await _repo.signOut();
    emit(AuthUnauthenticatedState());
  }
}
