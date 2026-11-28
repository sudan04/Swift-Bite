import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/cubit/app_user_cubit.dart';
import 'package:swift_bite/core/di/di_imports.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';
import 'package:swift_bite/core/theme/app_theme.dart';
import 'package:swift_bite/core/theme/cubit/theme_cubit.dart';
import 'package:swift_bite/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swift_bite/features/customer/home/presentation/bloc/customer_home_bloc.dart';
import 'package:swift_bite/features/customer/home/presentation/bloc/customer_menu_bloc.dart';
import 'package:swift_bite/features/customer/home/presentation/bloc/customer_restaurant_profile_bloc.dart';
import 'package:swift_bite/features/customer/orders/presentation/bloc/order_placement_bloc.dart';
import 'package:swift_bite/features/admin/menu/presentation/bloc/menu_items_bloc.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/bloc/restaurant_profile_bloc.dart';
import 'package:swift_bite/features/auth/presentation/screens/splash_screen.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/bloc/restaurant_registration_bloc.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/cubit/restaurant_registration_form_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SharedPrefsService.init();

  await initDependencies();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => serviceLocator<ThemeCubit>()..loadSavedTheme(),
        ),
        BlocProvider(create: (_) => serviceLocator<AuthBloc>()),
        BlocProvider(create: (_) => serviceLocator<AppUserCubit>()),
        BlocProvider(
          create: (_) => serviceLocator<RestaurantRegistrationFormCubit>(),
        ),
        BlocProvider(
          create: (_) => serviceLocator<RestaurantRegistrationSubmitBloc>(),
        ),
        BlocProvider(create: (_) => serviceLocator<MenuBloc>()),
        BlocProvider(create: (_) => serviceLocator<RestaurantProfileBloc>()),
        BlocProvider(create: (_) => serviceLocator<CustomerHomeBloc>()),
        BlocProvider(create: (_) => serviceLocator<CustomerMenuBloc>()),
        BlocProvider(
          create: (_) => serviceLocator<CustomerRestaurantProfileBloc>(),
        ),
        BlocProvider(create: (_) => serviceLocator<OrderPlacementBloc>()),
      ],
      child: SwiftBiteApp(),
    ),
  );
}

class SwiftBiteApp extends StatelessWidget {
  const SwiftBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          home: SplashScreen(),
        );
      },
    );
  }
}
