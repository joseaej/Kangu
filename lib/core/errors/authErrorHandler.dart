import 'package:supabase_flutter/supabase_flutter.dart';

String authErrorHandler(Object error){
  switch (error) {
    case AuthWeakPasswordException _:
      return "La contraseña debe ser más compleja";
    default:
  }
  return error.toString();
}