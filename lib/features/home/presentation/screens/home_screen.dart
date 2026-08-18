import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/widgets/loader.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/core/theme/app_text_styles.dart';
import 'package:swift_bite/core/theme/cubit/theme_cubit.dart';
import 'package:swift_bite/core/utils/show_snackbar.dart';
import 'package:swift_bite/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swift_bite/features/auth/presentation/screens/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Scaffold(
      appBar: AppBar(
        actionsIconTheme: null,
        actions: [
          BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthFailure) {
                showSnackbar(context, state.message);
              }

              if (state is AuthSignOutSuccessfull) {
                showSnackbar(context, "Logged out successfully");
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              }
            },
            builder: (context, state) {
              if (state is AuthLoading) {
                return Loader();
              }
              return IconButton(
                onPressed: () {
                  context.read<AuthBloc>().add(AuthSignOutRequested());
                },
                icon: Icon(Icons.logout),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Center(child: Text("Swift Bite", style: AppTextStyles.h1(p))),

          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, state) {
              return Switch(
                value: state == ThemeMode.dark,
                onChanged: (value) {
                  context.read<ThemeCubit>().toggle();
                },
              );
            },
          ),

          Center(child: Text("Home Screen", style: TextStyle(fontSize: 22))),
        ],
      ),
    );
  }
}
