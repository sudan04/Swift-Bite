import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:swift_bite/core/common/cubit/app_user_cubit.dart';
import 'package:swift_bite/core/network/connection_checker.dart';
import 'package:swift_bite/core/theme/cubit/theme_cubit.dart';
import 'package:swift_bite/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:swift_bite/features/auth/data/repository/auth_repository_impl.dart';
import 'package:swift_bite/features/auth/domain/repository/auth_repository.dart';
import 'package:swift_bite/features/auth/domain/usecase/current_user.dart';
import 'package:swift_bite/features/auth/domain/usecase/user_login.dart';
import 'package:swift_bite/features/auth/domain/usecase/user_logout.dart';
import 'package:swift_bite/features/auth/domain/usecase/user_signup.dart';
import 'package:swift_bite/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swift_bite/features/restaurant/data/data_sources/restaurant_menu_remote_data_source.dart';
import 'package:swift_bite/features/restaurant/data/repository/restaurant_menu_repository_impl.dart';
import 'package:swift_bite/features/restaurant/domain/repository/restaurant_menu_repository.dart';
import 'package:swift_bite/features/restaurant/domain/usecase/add_menu_item_usercase.dart';
import 'package:swift_bite/features/restaurant/domain/usecase/delete_menu_item_usecase.dart';
import 'package:swift_bite/features/restaurant/domain/usecase/get_all_menu_items_usecase.dart';
import 'package:swift_bite/features/restaurant/domain/usecase/update_menu_item_availability_usecase.dart';
import 'package:swift_bite/features/restaurant/domain/usecase/update_menu_item_usecase.dart';
import 'package:swift_bite/features/restaurant/domain/usecase/watch_menu_items_usecase.dart';
import 'package:swift_bite/features/restaurant/presentation/bloc/menu_items_bloc.dart';
import 'package:swift_bite/features/restaurant_registration/data/data_sources/restaurant_registration_remote_data_source.dart';
import 'package:swift_bite/features/restaurant_registration/data/repository/restaurant_registration_repository_impl.dart';
import 'package:swift_bite/features/restaurant_registration/domain/repository/restaurant_registration_repository.dart';
import 'package:swift_bite/features/restaurant_registration/domain/usecases/register_restaurant.dart';
import 'package:swift_bite/features/restaurant_registration/presentation/bloc/restaurant_registration_bloc.dart';
import 'package:swift_bite/features/restaurant_registration/presentation/cubit/restaurant_registration_form_cubit.dart';
import 'package:swift_bite/firebase_options.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  //core
  // theme change cubit
  serviceLocator.registerLazySingleton<ThemeCubit>(() => ThemeCubit());

  // app user(current logged in user)
  serviceLocator.registerLazySingleton<AppUserCubit>(() => AppUserCubit());

  // to check internet connection before calling api
  serviceLocator.registerLazySingleton<ConnectionChecker>(
    () => ConnectionCheckerImpl(
      internetConnection: InternetConnectionChecker.createInstance(),
    ),
  );

  //firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final fireStore = FirebaseFirestore.instance;

  final fireAuth = FirebaseAuth.instance;

  serviceLocator.registerLazySingleton<FirebaseFirestore>(() => fireStore);
  serviceLocator.registerLazySingleton<FirebaseAuth>(() => fireAuth);

  _initAuth();
  _initRestaurantRegistration();
  _initMenu();
}

void _initAuth() {
  serviceLocator
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(
        fireAuth: serviceLocator(),
        fireStore: serviceLocator(),
      ),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        authRemoteDataSource: serviceLocator(),
        connectionChecker: serviceLocator(),
      ),
    )
    ..registerLazySingleton<UserSignUp>(
      () => UserSignUp(authRepository: serviceLocator()),
    )
    ..registerLazySingleton<UserLogIn>(
      () => UserLogIn(authRepository: serviceLocator()),
    )
    ..registerLazySingleton<CurrentUser>(
      () => CurrentUser(authRepository: serviceLocator()),
    )
    ..registerLazySingleton<UserLogOut>(
      () => UserLogOut(authRepository: serviceLocator()),
    )
    ..registerFactory<AuthBloc>(
      () => AuthBloc(
        userSignUp: serviceLocator(),
        userLogIn: serviceLocator(),
        currentUser: serviceLocator(),
        userSignOut: serviceLocator(),
        appUserCubit: serviceLocator(),
      ),
    );
}

void _initRestaurantRegistration() {
  serviceLocator.registerLazySingleton<RestaurantRegistrationFormCubit>(
    () => RestaurantRegistrationFormCubit(),
  );

  serviceLocator
    ..registerLazySingleton<RestaurantRegistrationDataSource>(
      () => RestaurantRegistrationDataSourceImpl(
        httpClient: http.Client(),
        firestore: serviceLocator(),
      ),
    )
    ..registerLazySingleton<RestaurantRegistrationRepository>(
      () => RestaurantRegistrationRepositoryImpl(dataSource: serviceLocator()),
    )
    ..registerLazySingleton<RegisterRestaurant>(
      () => RegisterRestaurant(repository: serviceLocator()),
    )
    ..registerFactory<RestaurantRegistrationSubmitBloc>(
      () => RestaurantRegistrationSubmitBloc(useCase: serviceLocator()),
    );
}

void _initMenu() {
  serviceLocator
    ..registerLazySingleton<RestaurantMenuRemoteDataSource>(
      () => RestaurantMenuRemoteDataSourceImpl(
        firestore: serviceLocator(),
        client: http.Client(),
      ),
    )
    ..registerLazySingleton<RestaurantMenuRepository>(
      () => RestaurantMenuRepositoryImpl(dataSource: serviceLocator()),
    )
    ..registerLazySingleton<AddMenuItemUseCase>(
      () => AddMenuItemUseCase(serviceLocator()),
    )
    ..registerLazySingleton<GetAllMenuItemsUseCase>(
      () => GetAllMenuItemsUseCase(serviceLocator()),
    )
    ..registerLazySingleton<WatchMenuItemsUseCase>(
      () => WatchMenuItemsUseCase(serviceLocator()),
    )
    ..registerLazySingleton<UpdateMenuItemUseCase>(
      () => UpdateMenuItemUseCase(serviceLocator()),
    )
    ..registerLazySingleton<UpdateMenuItemAvailabilityUseCase>(
      () => UpdateMenuItemAvailabilityUseCase(serviceLocator()),
    )
    ..registerLazySingleton<DeleteMenuItemUseCase>(
      () => DeleteMenuItemUseCase(serviceLocator()),
    )
    ..registerFactory<MenuBloc>(
      () => MenuBloc(
        watchMenuItems: serviceLocator(),
        addMenuItem: serviceLocator(),
        updateMenuItem: serviceLocator(),
        updateMenuItemAvailability: serviceLocator(),
        deleteMenuItem: serviceLocator(),
      ),
    );
}
