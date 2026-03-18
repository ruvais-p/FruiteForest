import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruiteforest/common/utils/snackbars/error_snackbar_widget.dart';
import 'package:fruiteforest/common/widget/textfield_widget.dart';
import 'package:fruiteforest/feature/auth/bloc/auth_bloc.dart';
import 'package:fruiteforest/feature/auth/presentation/createuser/create_user_page.dart';
import 'package:fruiteforest/feature/auth/presentation/login/login_page.dart';
import 'package:fruiteforest/feature/auth/presentation/widgets/bottom_button_auth_widget.dart';
import 'package:fruiteforest/feature/auth/presentation/widgets/terms_and_policy_widget.dart';
import 'package:fruiteforest/feature/homepage/presentation/home_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool isPolicyAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            if (state.flow == 1) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CreateProfilePage()),
              );
            } else if (state.flow == 2) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
              );
            }
          } else if (state is AuthError) {
            AppErrorSnackBar.show(context, state.message);
          }
        },

        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.15,
                          ),
                          Text(
                            "Create Account",
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Sign up to get started",
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.08,
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          AppTextField(
                            hintText: "Enter your email",
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 16),
                          AppTextField(
                            hintText: "Enter your password",
                            controller: passwordController,
                            keyboardType: TextInputType.visiblePassword,
                            isPassword: true,
                          ),
                          const SizedBox(height: 16),
                          AppTextField(
                            hintText: "Confirm your password",
                            controller: confirmPasswordController,
                            keyboardType: TextInputType.visiblePassword,
                            isPassword: true,
                          ),
                          const SizedBox(height: 25),
                          TermsAndPolicyWidget(
                            onChanged: (value) {
                              isPolicyAccepted = value;
                            },
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.06,
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const LoginPage(),
                                ),
                              );
                            },
                            child: RichText(
                              text: TextSpan(
                                text: "Already have an account? ",
                                style: Theme.of(context).textTheme.labelMedium,
                                children: [
                                  TextSpan(
                                    text: "Login",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          decoration: TextDecoration.underline,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          BlocBuilder<AuthBloc, AuthState>(
                            builder: (context, state) {
                              return BottomButtonAuthWidget(
                                isLoading: state is AuthLoading,
                                onTap: () {
                                  final email = emailController.text.trim();
                                  final password = passwordController.text
                                      .trim();
                                  final confirmPassword =
                                      confirmPasswordController.text.trim();

                                  if (email.isEmpty) {
                                    AppErrorSnackBar.show(
                                      context,
                                      "Please enter your email",
                                    );
                                    return;
                                  }

                                  if (!email.contains('@') ||
                                      !email.contains('.')) {
                                    AppErrorSnackBar.show(
                                      context,
                                      "Please enter a valid email address",
                                    );
                                    return;
                                  }

                                  if (password.isEmpty) {
                                    AppErrorSnackBar.show(
                                      context,
                                      "Please enter a password",
                                    );
                                    return;
                                  }

                                  if (password.length < 6) {
                                    AppErrorSnackBar.show(
                                      context,
                                      "Password must be at least 6 characters",
                                    );
                                    return;
                                  }

                                  if (password != confirmPassword) {
                                    AppErrorSnackBar.show(
                                      context,
                                      "Passwords do not match",
                                    );
                                    return;
                                  }

                                  if (!isPolicyAccepted) {
                                    AppErrorSnackBar.show(
                                      context,
                                      "Please accept Terms & Conditions",
                                    );
                                    return;
                                  }

                                  context.read<AuthBloc>().add(
                                    SignUpEvent(
                                      email: email,
                                      password: password,
                                    ),
                                  );
                                },
                                buttonText: "SIGN UP",
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
