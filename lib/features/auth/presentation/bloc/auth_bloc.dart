import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/cubit/app_user_cubit.dart';
import 'package:swift_bite/core/common/entities/user_entity.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';
import 'package:swift_bite/core/usecase/usecase.dart';
import 'package:swift_bite/features/auth/domain/usecase/current_user.dart';
import 'package:swift_bite/features/auth/domain/usecase/user_login.dart';
import 'package:swift_bite/features/auth/domain/usecase/user_logout.dart';
import 'package:swift_bite/features/auth/domain/usecase/user_signup.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignUp _userSignUp;
  final UserLogIn _userLogIn;
  final CurrentUser _currentUser;
  final UserLogOut _userSignOut;
  final AppUserCubit _appUserCubit;

  AuthBloc({
    required UserSignUp userSignUp,
    required UserLogIn userLogIn,
    required CurrentUser currentUser,
    required UserLogOut userSignOut,
    required AppUserCubit appUserCubit,
  }) : _userSignUp = userSignUp,
       _userLogIn = userLogIn,
       _currentUser = currentUser,
       _userSignOut = userSignOut,
       _appUserCubit = appUserCubit,
       super(AuthInitial()) {
    on<AuthSignUpRequested>(_onAuthSignUp);
    on<AuthSignInRequested>(_onAuthLogIn);
    on<AuthSignOutRequested>(_onAuthLogOut);
    on<AuthIsUserLoggedIn>(_onAuthIsUserLoggedIn);
  }

  Future<void> _onAuthSignUp(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _userSignUp(
      UserSignUpParams(
        name: event.name,
        email: event.email,
        password: event.password,
        phone: event.phone,
      ),
    );

    if (res.isLeft()) {
      emit(
        AuthFailure(
          message: res.getLeft().match(
            () => 'Unknown error',
            (failure) => failure.message,
          ),
        ),
      );
      return;
    }

    final user = res.getRight().match(
      () => throw StateError('Signup returned no user'),
      (value) => value,
    );
    await _completeLogin(user, emit);
  }

  Future<void> _onAuthLogIn(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _userLogIn(
      UserSigninParams(email: event.email, password: event.password),
    );

    if (res.isLeft()) {
      emit(
        AuthFailure(
          message: res.getLeft().match(
            () => 'Unknown error',
            (failure) => failure.message,
          ),
        ),
      );
      return;
    }

    final user = res.getRight().match(
      () => throw StateError('Login returned no user'),
      (value) => value,
    );
    await _completeLogin(user, emit);
  }

  Future<void> _onAuthLogOut(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _userSignOut(NoParams());

    if (res.isLeft()) {
      emit(
        AuthFailure(
          message: res.getLeft().match(
            () => 'Unknown error',
            (failure) => failure.message,
          ),
        ),
      );
      return;
    }

    await SharedPrefsService.logout();
    _appUserCubit.updateUser(null);
    emit(AuthSignOutSuccessfull());
  }

  Future<void> _onAuthIsUserLoggedIn(
    AuthIsUserLoggedIn event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final res = await _currentUser(NoParams());

    if (res.isLeft()) {
      emit(
        AuthFailure(
          message: res.getLeft().match(
            () => 'Unknown error',
            (failure) => failure.message,
          ),
        ),
      );
      return;
    }

    final user = res.getRight().match(
      () => throw StateError('Current user lookup returned no user'),
      (value) => value,
    );
    _appUserCubit.updateUser(user);
    await SharedPrefsService.setLoggedIn(role: user.role, userId: user.id);
    emit(AuthLoggedInChecked());
  }

  Future<void> _completeLogin(UserEntity user, Emitter<AuthState> emit) async {
    await SharedPrefsService.setLoggedIn(role: user.role, userId: user.id);
    _appUserCubit.updateUser(user);
    emit(AuthSuccess(user: user));
  }
}
