import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/widgets/loader.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/core/utils/show_snackbar.dart';
import 'package:swift_bite/features/auth/domain/validators/auth_field_validators.dart';
import 'package:swift_bite/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swift_bite/features/auth/presentation/screens/login_screen.dart';
import 'package:swift_bite/features/auth/presentation/widgets/auth_button.dart';
import 'package:swift_bite/features/auth/presentation/widgets/auth_field.dart';
import 'package:swift_bite/features/auth/presentation/widgets/role_picker.dart';
import 'package:swift_bite/features/customer/home/presentation/screens/customer_bottom_nav_screen.dart';
import 'package:swift_bite/features/restaurant_registration/presentation/screens/restaurant_registratrion_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
  }

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  // ignore: unused_field
  String? _selectedRole;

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
                    Text(
                      "Create Account",
                      style: TextStyle(
                        color: p.brandOrange,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "Choose your role to get started",
                      style: TextStyle(color: Colors.grey, fontSize: 20),
                    ),

                    SizedBox(height: 20),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: RolePicker(
                        onRoleSelected: (role) {
                          setState(() => _selectedRole = role);
                        },
                      ),
                    ),

                    SizedBox(height: 15),

                    AuthField(
                      emailController: _nameController,
                      labelText: "Full name",
                      hintText: "Ram Bahadur",
                      validator: AuthFieldValidator.validateName,
                    ),

                    SizedBox(height: 15),

                    AuthField(
                      emailController: _emailController,
                      labelText: "Email",
                      hintText: "you@example.com",
                      validator: AuthFieldValidator.validateEmail,
                    ),

                    SizedBox(height: 15),

                    AuthField(
                      emailController: _phoneController,
                      labelText: "Phone",
                      hintText: "98xxxxxxxx",
                      validator: AuthFieldValidator.validatePhone,
                    ),

                    SizedBox(height: 12),

                    AuthField(
                      emailController: _passwordController,
                      labelText: "Password",
                      hintText: "********",
                      obscuredText: true,
                      validator: AuthFieldValidator.validatePassword,
                    ),

                    SizedBox(height: 30),

                    BlocConsumer<AuthBloc, AuthState>(
                      listener: (context, state) {
                        if (state is AuthSuccess) {
                          showSnackbar(context, "User created successfully");
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  state.user.role == "customer"
                                  ? CustomerBottomNavScreen()
                                  : RestaurantRegistrationScreen(),
                            ),
                          );
                        }
                        if (state is AuthFailure) {
                          showSnackbar(context, state.message, isError: true);
                        }
                      },
                      builder: (context, state) {
                        if (state is AuthLoading) {
                          return Loader();
                        }
                        return AuthButton(
                          title: "Sign up",
                          onTap: () {
                            handleSignup();
                          },
                        );
                      },
                    ),

                    SizedBox(height: 20),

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
                                text: ' Sign in',

                                style: TextStyle(
                                  fontSize: 20,
                                  color: p.brandOrange,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LoginScreen(),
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

  void handleSignup() {
    if (_selectedRole == null) {
      showSnackbar(context, "Please select role");
      return;
    }

    if (_formKey.currentState!.validate()) {
      final String role = _selectedRole!;
      final String name = _nameController.text.trim();
      final String email = _emailController.text.trim();
      final String password = _passwordController.text.trim();
      final String phone = _phoneController.text.trim();

      context.read<AuthBloc>().add(
        AuthSignUpRequested(
          name: name,
          email: email,
          password: password,
          phone: phone,
          role: role,
        ),
      );
    }
  }
}
