import 'package:firebase_auth/firebase_auth.dart';
import '../domain/app_user.dart';

abstract class AuthRepository {
  Stream<AppUser?> watchAuthState();
  Future<AppUser> signInWithEmail(String email, String password);
  Future<AppUser> signUpWithEmail(String email, String password);
  Future<void> signOut();
  AppUser? get currentUser;
}
