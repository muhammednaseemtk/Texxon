import 'package:flutter/material.dart';
import 'package:taxxon/view/auth/login_screen.dart';
import '../serivce/auth_service.dart';
import '../view/home/home_screen.dart';

class AuthController extends ChangeNotifier {
  final AuthService _service;

  AuthController(this._service);

  bool isLoading = false;

  Future<void> signUp({
    required BuildContext context,
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading(true);

    try {
      final user = await _service.signUp(
        name: name,
        email: email,
        password: password,
      );

      if (user != null && context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
          (route) => false,
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      _setLoading(false);
    }
  }

  Future<void> login({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    _setLoading(true);

    try {
      final user = await _service.login(email: email, password: password);

      if (user != null && context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
          (route) => false,
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout(BuildContext context) async {
    await _service.logout();

    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
        (route) => false,
      );
    }
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}
