import 'package:flutter/material.dart';
import 'package:petshop/features/auth/application/login_use_case.dart';
import 'package:petshop/features/auth/infrastructure/remote/auth_api.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginUseCase login;

  LoginViewModel({required this.login});

  bool isLoading = false;
  String? errorMessage;

  /// Returns true when the login succeeds.
  Future<bool> submit(String email, String password) async {
    if (email.trim().isEmpty || password.isEmpty) {
      errorMessage = 'Please enter your email and password.';
      notifyListeners();
      return false;
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await login.execute(email, password);
      isLoading = false;
      notifyListeners();
      return true;
    } on InvalidCredentialsException {
      errorMessage = 'Invalid email or password.';
    } catch (_) {
      errorMessage = 'Could not connect to the server. Please try again.';
    }

    isLoading = false;
    notifyListeners();
    return false;
  }
}
