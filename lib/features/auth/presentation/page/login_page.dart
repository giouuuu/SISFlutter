import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_kit/core/pages/widget/custom_text_field.dart';
import 'package:flutter_kit/features/auth/presentation/auth/auth_cubit.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(10),
          ),
          width: 450,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 15),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Make the height dynamic
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Sign-In',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                SizedBox(height: 20),
                CustomTextField(
                  controller: usernameController,
                  label: 'Username',
                  icon: LucideIcons.userRoundPen,
                ),

                SizedBox(height: 20),
                CustomTextField(
                  controller: passwordController,
                  label: 'Password',
                  icon: LucideIcons.lock,
                  obscureText: true,
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: Text('forgot your password'),
                      ),
                      const Spacer(),
                      ElevatedButton(
                        onPressed: () {
                          context.go('/');
                          context.read<AuthCubit>().startUpLogIn();
                        },

                        child: Row(
                          children: [
                            Text('Login'),
                            SizedBox(width: 5),
                            Icon(LucideIcons.logIn),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Text.rich(
                  TextSpan(
                    text: 'Don\'t have an account? ',
                    children: [
                      TextSpan(
                        text: 'Sign Up',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
