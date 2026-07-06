import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_service.dart';

class AuthService {
  static SupabaseClient get _client => SupabaseService.client;

  static User? get currentUser => _client.auth.currentUser;
  static bool get isLoggedIn => currentUser != null;

  static Stream<AuthState> get authStateChanges =>
      _client.auth.onAuthStateChange;

  static Future<String?> signInWithEmail(String email, String password) async {
    try {
      await _client.auth.signInWithPassword(email: email, password: password);
      return null;
    } on AuthException catch (e) {
      return e.message;
    }
  }

  static Future<String?> signUpWithEmail(
      String email, String password, String fullName) async {
    try {
      await _client.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': fullName},
      );
      return null;
    } on AuthException catch (e) {
      return e.message;
    }
  }

  static Future<void> signOut() async {
    await _client.auth.signOut();
  }

  static String get displayName {
    final user = currentUser;
    if (user == null) return 'Guest';
    return user.userMetadata?['full_name'] as String? ??
        user.email?.split('@').first ??
        'User';
  }
}
