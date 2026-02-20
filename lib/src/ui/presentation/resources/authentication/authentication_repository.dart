import 'package:firebase_auth/firebase_auth.dart';
import 'authentication_provider.dart';

class AuthenticationRepository {
  final AuthenticationProvider provider = AuthenticationProvider();

  /// Listen to Auth State Changes
  Stream<User?> get userStream => provider.user;

  /// Anonymous Login
  Future<UserCredential> loginAnonymously() async {
    return await provider.signInAnonymously();
  }

  /// Logout
  Future<void> logout() async {
    await provider.signOut();
  }
}
