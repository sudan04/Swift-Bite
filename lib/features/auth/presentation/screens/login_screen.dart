import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/models/user_roles.dart';
import 'package:swift_bite/core/common/widgets/loader.dart';
import 'package:swift_bite/core/services/FireBaseServices/has_restaurant_registered.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/core/utils/show_snackbar.dart';
import 'package:swift_bite/features/auth/domain/validators/auth_field_validators.dart';
import 'package:swift_bite/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swift_bite/features/auth/presentation/screens/signup_screen.dart';
import 'package:swift_bite/features/auth/presentation/widgets/auth_button.dart';
import 'package:swift_bite/features/auth/presentation/widgets/auth_field.dart';
import 'package:swift_bite/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:swift_bite/features/customer/home/presentation/screens/customer_bottom_nav_screen.dart';
import 'package:swift_bite/features/restaurant/presentation/screens/restaurant_bottom_nav_screen.dart';
import 'package:swift_bite/features/restaurant_registration/presentation/screens/restaurant_registratrion_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Scaffold(
      backgroundColor: p.bgScaffold,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      alignment: AlignmentGeometry.centerLeft,
                      "assets/images/core/swift_bite_logo.png",
                      height: 120,
                      width: 120,
                    ),

                    SizedBox(height: 12),
                    Text(
                      "SwiftBite",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: p.brandOrange,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "Sign in to continue",
                      textAlign: TextAlign.left,
                      style: TextStyle(fontSize: 18, color: Color(0xffA5B2C3)),
                    ),

                    SizedBox(height: 20),

                    //email field
                    AuthField(
                      emailController: _emailController,
                      hintText: "you@example.com",
                      labelText: "Email",
                      validator: AuthFieldValidator.validateEmail,
                    ),

                    SizedBox(height: 15),

                    AuthField(
                      emailController: _passwordController,
                      labelText: "Password",
                      hintText: "********",
                      obscuredText: true,
                      validator: AuthFieldValidator.validatePassword,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "Forgot password?",
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              color: p.brandOrange,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    // sign in button
                    BlocConsumer<AuthBloc, AuthState>(
                      listener: (context, state) {
                        if (state is AuthFailure) {
                          showSnackbar(context, state.message);
                        }

                        if (state is AuthSuccess) {
                          showSnackbar(context, "Logged in successfully");
                          _navigateAfterLogin(state);
                        }
                      },
                      builder: (context, state) {
                        if (state is AuthLoading) {
                          return Loader();
                        }
                        return AuthButton(
                          title: "Sign in",
                          onTap: () {
                            _handleLogin();
                          },
                        );
                      },
                    ),

                    SizedBox(height: 30),

                    Row(
                      children: [
                        const Expanded(
                          child: Divider(
                            color: Colors.grey,
                            thickness: 1,
                            endIndent: 15,
                          ),
                        ),
                        Text(
                          'or',
                          style: TextStyle(color: Colors.grey, fontSize: 22),
                        ),
                        const Expanded(
                          child: Divider(
                            color: Colors.grey,
                            thickness: 1,
                            indent: 15,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    // google sign in button
                    GoogleSignInButton(onTap: () {}),

                    SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: <TextSpan>[
                              TextSpan(
                                text: "Don't have an account?",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Color.fromARGB(239, 111, 100, 102),
                                ),
                              ),
                              TextSpan(
                                text: ' Sign up',

                                style: TextStyle(
                                  fontSize: 20,
                                  color: p.brandOrange,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SignupScreen(),
                                      ),
                                    );
                                  },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      final String email = _emailController.text.trim();
      final String password = _passwordController.text.trim();

      context.read<AuthBloc>().add(
        AuthSignInRequested(email: email, password: password),
      );
    }
  }

  Future<void> _navigateAfterLogin(AuthSuccess state) async {
    final String role = state.user.role;

    if (role == UserRoles.restaurant) {
      final registered = await hasRestaurantRegistered();

      if (!mounted) return;

      if (registered) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const RestaurantBottomNavScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const RestaurantRegistrationScreen(),
          ),
        );
      }
    } else if (role == "customer") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const CustomerBottomNavScreen()),
      );
    } else {
      showSnackbar(context, "Invalid user role");
    }
  }
}
