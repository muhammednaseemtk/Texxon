import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taxxon/controller/auth_controller.dart';
import 'package:taxxon/controller/main_controller.dart';
import 'package:taxxon/serivce/auth_service.dart';
import 'package:taxxon/view/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MainScreenController()),

        Provider<AuthService>(
          create: (_) => AuthService(),
        ),

        ChangeNotifierProvider(
          create: (context) => AuthController(
            Provider.of<AuthService>(context, listen: false),
          ),
        ),
      ],
      child: const Taxxon(),
    ),
  );
}

class Taxxon extends StatelessWidget {
  const Taxxon({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}