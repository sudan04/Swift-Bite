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
    on<AuthEvent>((_, emit) => emit(AuthLoading()));
    on<AuthSignUpRequested>(_onAuthSignUp);
    on<AuthSignInRequested>(_onAuthLogIn);
    on<AuthSignOutRequested>(_onAuthLogOut);
    on<AuthIsUserLoggedIn>(_onAuthIsUserLoggedIn);
  }

  void _onAuthSignUp(AuthSignUpRequested event, Emitter<AuthState> emit) async {
    final res = await _userSignUp(
      UserSignUpParams(
        name: event.name,
        email: event.email,
        password: event.password,
        phone: event.phone,
        role: event.role,
      ),
    );

    res.fold((failure) => emit(AuthFailure(message: failure.message)), (user) {
      SharedPrefsService.setLoggedIn(role: user.role, userId: user.id);
      _emitAuthSuccess(user, emit);
    });
  }

  void _onAuthLogIn(AuthSignInRequested event, Emitter<AuthState> emit) async {
    final res = await _userLogIn(
      UserSigninParams(email: event.email, password: event.password),
    );

    res.fold((failure) => emit(AuthFailure(message: failure.message)), (user) {
      SharedPrefsService.setLoggedIn(role: user.role, userId: user.id);
      _emitAuthSuccess(user, emit);
    });
  }

  void _onAuthLogOut(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final res = await _userSignOut(NoParams());

    res.fold((failure) => emit(AuthFailure(message: failure.message)), (msg) {
      SharedPrefsService.logout;
      emit(AuthSignOutSuccessfull());
    });
  }

  void _onAuthIsUserLoggedIn(
    AuthIsUserLoggedIn event,
    Emitter<AuthState> emit,
  ) async {
    final res = await _currentUser(NoParams());

    res.fold((failure) => emit(AuthFailure(message: failure.message)), (user) {
      _appUserCubit.updateUser(user);
      SharedPrefsService.setLoggedIn(role: user.role, userId: user.id);
      emit(AuthLoggedInChecked());
    });
  }

  void _emitAuthSuccess(UserEntity user, Emitter<AuthState> emit) {
    _appUserCubit.updateUser(user);
    emit(AuthSuccess(user: user));
  }
}
