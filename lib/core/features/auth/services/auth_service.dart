// ignore_for_file: use_build_context_synchronously

import 'package:flover_hub/core/components/utils/constants.dart';
import 'package:flover_hub/core/components/utils/package_export.dart';
import 'package:flover_hub/core/features/auth/model/login_response_model.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Signup
  Future<LoginResponseModel> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final AuthResponse res = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      return LoginResponseModel(message: "Login successful", data: res);
    } on AuthException catch (e) {
      // AuthException has .message, .code and .statusCode (if present)
      printData(
        "AuthException:",
        "${e.message} code=${e.code} status=${e.statusCode}",
      );
      return LoginResponseModel(message: e.message, data: null);
    } catch (e) {
      // fallback
      printData("Unexpected error:", "$e");
      return LoginResponseModel(message: e.toString(), data: null);
    }
  }

  Future<LoginResponseModel> signInWithGoogle() async {
    try {
      var res = await _supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'your-app-scheme://login-callback',
      );
      return LoginResponseModel(
        message: "Login successful",
        data: null,
        authenticated: res,
      );
    } on AuthException catch (e) {
      printData(
        "Google Login:",
        "${e.message} code=${e.code} status=${e.statusCode}",
      );
      return LoginResponseModel(message: e.message, data: null);
    } catch (e) {
      printData("Unexpected error:", "$e");
      return LoginResponseModel(message: e.toString(), data: null);
    }
  }

  Future<LoginResponseModel> signInWithApple() async {
    try {
      var res = await _supabase.auth.signInWithOAuth(
        OAuthProvider.apple,
        redirectTo: 'your-app-scheme://login-callback',
      );
      return LoginResponseModel(
        message: "Login successful",
        data: null,
        authenticated: res,
      );
    } on AuthException catch (e) {
      printData(
        "Google Login:",
        "${e.message} code=${e.code} status=${e.statusCode}",
      );
      return LoginResponseModel(message: e.message, data: null);
    } catch (e) {
      printData("Unexpected error:", "$e");
      return LoginResponseModel(message: e.toString(), data: null);
    }
  }

  // Login

  Future<LoginResponseModel> userLogin({
    required String email,
    required String password,
  }) async {
    try {
      final AuthResponse res = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      return LoginResponseModel(message: "Login successful", data: res);
    } on AuthException catch (e) {
      // AuthException has .message, .code and .statusCode (if present)
      printData(
        "AuthException:",
        "${e.message} code=${e.code} status=${e.statusCode}",
      );
      return LoginResponseModel(message: e.message, data: null);
    } catch (e) {
      // fallback
      printData("Unexpected error:", "$e");
      return LoginResponseModel(message: e.toString(), data: null);
    }
  }

  // Logout
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  // Get current user
  User? get currentUser => _supabase.auth.currentUser;
}
