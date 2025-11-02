import 'package:flutter/material.dart';
import 'package:kangu/core/errors/authErrorHandler.dart';
import 'package:kangu/data/repositories/auth_repository.dart';

class RegisterViewModel extends ChangeNotifier {
  final AuthRepository repository;
  bool _isLoading = false;
  String? errorMessage;
  bool succses =false ;
  RegisterViewModel({required this.repository});

  Future<void> onRegisterButtonPressed(String email, String password) async {
    try {
      _updateLoadingValue();
      await repository.signUp(email, password);
      succses = true;
      errorMessage = null;
      _updateLoadingValue();
    } catch (e) {
      _updateErrorMessage(e);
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
