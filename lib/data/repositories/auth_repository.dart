import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  final SupabaseClient _supabaseClient = Supabase.instance.client;
  Stream<User?> get authStateChanges =>
      _supabaseClient.auth.onAuthStateChange.map((data) => data.session?.user);

  Future<void> signInWithPassword(String email, String password) async {
    final AuthResponse response = await _supabaseClient.auth.signInWithPassword(
      password: password,
      email: email,
    );
    if (response.user == null) throw Exception("User null");
  }

  Future<void> signUp(String email, String password) async {
    final AuthResponse response = await _supabaseClient.auth.signUp(
        password: password,
        email: email,
      );
      if (response.user == null) throw Exception("User null");
  }

  Future<void> signOut() async {
    await _supabaseClient.auth.signOut();
  }
}
