import 'package:auth_app/pages/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final _supabase = Supabase.instance.client;

  //sign in with email
  Future<String?> signin(String email, String password) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user != null) {
        return null;
      }
      return "An unknow error occured";
    } on AuthException catch (e) {
      return e.message;
    } catch (e) {
      return "Erro: $e";
    }
  }

  //sign up with email
  Future<String?> signup(String email, String password) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );
      if (response.user != null) {
        return null;
      }
      return "An unknow error occured";
    } on AuthException catch (e) {
      return e.message;
    } catch (e) {
      return "Erro: $e";
    }
  }

  //signout email;
  Future<void> logout(BuildContext context) async {
    try {
      await _supabase.auth.signOut();
      if (!context.mounted) return;
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => LoginScreen()));
    } catch (e) {
      {
        print('Logout Error $e');
      }
    }
  }
}
