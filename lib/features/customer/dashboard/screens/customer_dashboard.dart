import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swift_bite/features/auth/presentation/screens/login_screen.dart';

class CustomerDashboard extends StatefulWidget {
  const CustomerDashboard({super.key});

  @override
  State<CustomerDashboard> createState() => _CustomerDashboardState();
}

class _CustomerDashboardState extends State<CustomerDashboard> {
  @override
  void initState() {
    super.initState();

    context.read<AuthBloc>().add(AuthIsUserLoggedIn());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Text("Customer Dashboard")),
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthSignOutSuccessfull) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              }
            },
            child: IconButton(
              onPressed: () =>
                  context.read<AuthBloc>().add(AuthSignOutRequested()),
              icon: Icon(Icons.logout, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
