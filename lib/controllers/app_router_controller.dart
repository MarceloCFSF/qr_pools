import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_polls/controllers/auth_controller.dart';
import 'package:qr_polls/pages/login_screen.dart';
import 'package:qr_polls/pages/not_found_screen.dart';
import 'package:qr_polls/pages/polls_list.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (context) {
        final auth = Provider.of<AuthController>(context);

        final isLoggedIn = auth.isLoggedIn;

        if (!isLoggedIn && settings.name != '/login') {
          return const LoginScreen();
        }

        switch (settings.name) {
          case '/':
            return const PoolsList();

          case '/login':
            return isLoggedIn ? const PoolsList() : const LoginScreen();

          default:
            return const NotFoundScreen();
        }
      },
    );
  }
}
