import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/navigation/auth_navigation.dart';
import 'package:swift_bite/core/common/widgets/loader.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/core/utils/show_snackbar.dart';
import 'package:swift_bite/features/auth/domain/validators/auth_field_validators.dart';
import 'package:swift_bite/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swift_bite/features/auth/presentation/screens/signup_screen.dart';
import 'package:swift_bite/features/auth/presentation/widgets/auth_button.dart';
import 'package:swift_bite/features/auth/presentation/widgets/auth_field.dart';
import 'package:swift_bite/features/auth/presentation/widgets/google_sign_in_button.dart';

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
        child: ResponsiveContent(
          maxWidth: 520,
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
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Sign in to continue",
                        textAlign: TextAlign.left,
                        style: TextStyle(fontSize: 16, color: p.textSecondary),
                      ),

                      SizedBox(height: 20),

                      //email field
                      AuthField(
                        emailController: _emailController,
                        hintText: "you@example.com",
                        labelText: "Email",
                        textInputType: TextInputType.emailAddress,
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
                                fontSize: 14,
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
                            showSnackbar(context, state.message, isError: true);
                          }

                          if (state is AuthSuccess) {
                            final didNavigate =
                                AuthNavigation.replaceWithRoleHome(
                                  context,
                                  state.user.role,
                                );
                            if (!didNavigate) {
                              showSnackbar(
                                context,
                                "Invalid user role",
                                isError: true,
                              );
                            }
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
                          Expanded(
                            child: Divider(
                              color: p.borderStrong,
                              thickness: 1,
                              endIndent: 15,
                            ),
                          ),
                          Text(
                            'or',
                            style: TextStyle(
                              color: p.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: p.borderStrong,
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
                                    fontSize: 14,
                                    color: p.textSecondary,
                                  ),
                                ),
                                TextSpan(
                                  text: ' Sign up',

                                  style: TextStyle(
                                    fontSize: 14,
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
}
