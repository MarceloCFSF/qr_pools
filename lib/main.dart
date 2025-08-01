import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:qr_polls/controllers/app_router_controller.dart';
import 'package:qr_polls/controllers/auth_controller.dart';
import 'package:qr_polls/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthController())
      ],
      child: const MaterialApp(
        title: 'QR Polls',
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}
