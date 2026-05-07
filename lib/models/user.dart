import 'package:flutter/foundation.dart';

class User {
  final String username;
  final String password;

  static const String testUsername = "user";
  static const String testPassword = "pass12345";

  User({required this.username, required this.password});

  bool validarLogin(String userInput, String passInput) {
    return userInput == testUsername && passInput == testPassword;
  }

  String? validarUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Introduce un usuario';
    }
    return null;
  }

  String? validarPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Introduce una contraseña';
    }
    if (value.length < 7) {
      return 'Debe tener al menos 7 caracteres';
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(value)) {
      return 'Debe contener letras';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Debe contener números';
    }
    return null;
  }

  void forgotPassword() {
    debugPrint('Your user is: "$testUsername"');
    debugPrint('Your password is: "$testPassword"');
  }
}
