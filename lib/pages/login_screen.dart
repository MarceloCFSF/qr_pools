import 'package:flutter/material.dart';
import 'package:qr_polls/components/google_sign_in_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: GoogleSignInButton(),
    );
  }
}
