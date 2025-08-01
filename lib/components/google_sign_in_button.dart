import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_polls/controllers/auth_controller.dart';
import 'package:sign_in_button/sign_in_button.dart';

class GoogleSignInButton extends StatefulWidget {
  const GoogleSignInButton({super.key});

  @override
  State<GoogleSignInButton> createState() => _GoogleSignInButtonState();
}

class _GoogleSignInButtonState extends State<GoogleSignInButton> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 50,
        child: SignInButton(
          Buttons.google,
          onPressed: context.read<AuthController>().signInWithGoogle,
          text: "Entrar com o Google",
        ),
      ),
    );
  }
}
