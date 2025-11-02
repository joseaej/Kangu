import 'package:flutter/material.dart';
import 'package:kangu/core/errors/authErrorHandler.dart';
import 'package:kangu/data/repositories/auth_repository.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository repository;
  bool _isLoading = false;
  String? errorMessage;
  bool succses=false;
  LoginViewModel({required this.repository});

  Future<void> onLoginButtonPressed(String email, String password) async {
    try {
      _updateLoadingValue();
      await repository.signInWithPassword(email, password);
      errorMessage=null;
      succses = true;
      notifyListeners();
    } catch (e) {
      _updateErrorMessage(e.toString());
    }
  }

  void _updateLoadingValue() {
    _isLoading = !_isLoading;
    notifyListeners();
  }

  void _updateErrorMessage(Object message){
    errorMessage = authErrorHandler(message);
    notifyListeners();
  }
}
