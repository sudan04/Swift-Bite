part of 'di_imports.dart';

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
  _initRestaurantProfile();
  _initCustomerHome();
  _initCart();
  _initOrders();
  _initDeliveryStaff();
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
    ..registerLazySingleton<GetRestaurantSetup>(
      () => GetRestaurantSetup(repository: serviceLocator()),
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

void _initRestaurantProfile() {
  serviceLocator
    ..registerLazySingleton<RestaurantProfileRemoteDataSource>(
      () => RestaurantProfileRemoteDataSourceImpl(firestore: serviceLocator()),
    )
    ..registerLazySingleton<RestaurantProfileRepository>(
      () => RestaurantProfileRepositoryImpl(dataSource: serviceLocator()),
    )
    ..registerLazySingleton<GetRestaurantProfileUseCase>(
      () => GetRestaurantProfileUseCase(serviceLocator()),
    )
    ..registerFactory<RestaurantProfileBloc>(
      () => RestaurantProfileBloc(getRestaurantProfile: serviceLocator()),
    );
}

void _initCustomerHome() {
  serviceLocator
    ..registerLazySingleton<CustomerRestaurantRemoteDataSource>(
      () => CustomerRestaurantRemoteDataSourceImpl(firestore: serviceLocator()),
    )
    ..registerLazySingleton<CustomerRestaurantRepository>(
      () => CustomerRestaurantRepositoryImpl(dataSource: serviceLocator()),
    )
    ..registerLazySingleton<GetAllRestaurantsUseCase>(
      () => GetAllRestaurantsUseCase(serviceLocator()),
    )
    ..registerFactory<CustomerHomeBloc>(
      () => CustomerHomeBloc(getAllRestaurants: serviceLocator()),
    )
    ..registerFactory<CustomerMenuBloc>(
      () => CustomerMenuBloc(watchMenuItems: serviceLocator()),
    )
    ..registerFactory<CustomerRestaurantProfileBloc>(
      () =>
          CustomerRestaurantProfileBloc(getRestaurantProfile: serviceLocator()),
    );
}

void _initCart() {
  serviceLocator
    ..registerLazySingleton<CartRepository>(
      () => CartRepositoryImpl(dataSource: CartLocalDataSource.instance),
    )
    ..registerFactory<CartController>(
      () => CartController(repository: serviceLocator()),
    );
}

void _initOrders() {
  serviceLocator
    ..registerLazySingleton<OrderRemoteDataSource>(
      () => OrderRemoteDataSourceImpl(firestore: serviceLocator()),
    )
    ..registerLazySingleton<OrderRepository>(
      () => OrderRepositoryImpl(remoteDataSource: serviceLocator()),
    )
    ..registerLazySingleton<PlaceOrder>(
      () => PlaceOrder(repository: serviceLocator()),
    )
    ..registerLazySingleton<WatchCustomerOrders>(
      () => WatchCustomerOrders(repository: serviceLocator()),
    )
    ..registerLazySingleton<WatchRecentOrders>(
      () => WatchRecentOrders(repository: serviceLocator()),
    )
    ..registerLazySingleton<UpdateOrderStatus>(
      () => UpdateOrderStatus(repository: serviceLocator()),
    )
    ..registerFactory<OrderPlacementBloc>(
      () => OrderPlacementBloc(placeOrder: serviceLocator()),
    );
}

void _initDeliveryStaff() {
  serviceLocator
    ..registerLazySingleton<DeliveryStaffRemoteDataSource>(
      () => DeliveryStaffRemoteDataSourceImpl(firestore: serviceLocator()),
    )
    ..registerLazySingleton<DeliveryStaffRepository>(
      () => DeliveryStaffRepositoryImpl(dataSource: serviceLocator()),
    );
}
