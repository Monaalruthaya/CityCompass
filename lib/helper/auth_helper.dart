import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthHelper {
  static FirebaseAuth auth = FirebaseAuth.instance;

  static Future<User?> signUp({required String email, required String password, required BuildContext context}) async {
    try {
      var result = await auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      debugPrint('User created: ${result.user!.uid}');
      if (result.user != null) {
        return result.user!;
      }
    } on FirebaseAuthException catch (error) {
      if (context.mounted) {
        if (error.code == 'invalid-email') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Invalid email provided for that user'),
            ),
          );
        }
        if (error.code == 'email-already-in-use') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Email already in use. Try another email.'),
            ),
          );
        }
        if (error.code == 'user-disabled') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('User disabled by the administrator. Contact support.'),
            ),
          );
        }
        if (error.code == 'too-many-requests') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Too many requests to sign up. Try again later.'),
            ),
          );
        }
        if (error.code == 'operation-not-allowed') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Operation not allowed by the administrator. Contact support.'),
            ),
          );
        }
        if (error.code == 'network-request-failed') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Network request failed due to poor internet connection. Try again later.'),
            ),
          );
        }
        else{
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Something went wrong. Try again later.'),
            ),
          );

        }
      }
    }
    return null;
  }

  static Future<User?> signIn({required String email, required String password, required BuildContext context}) async {
    try {
      var result = await auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      debugPrint('User signed in: ${result.user!.uid}');
      if (result.user != null) {
        return result.user!;
      }
    } on FirebaseAuthException catch (error) {
      if (context.mounted) {
        if (error.code == 'user-not-found') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No user found for that email'),
            ),
          );
        }
        if (error.code == 'invalid-email') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Invalid email provided for that user'),
            ),
          );
        }
        if (error.code == 'wrong-password') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Wrong password provided for that user.'),
            ),
          );
        }
        if (error.code == 'user-disabled') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('User disabled by the administrator. Contact support.'),
            ),
          );
        }
        if (error.code == 'too-many-requests') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Too many requests to log in. Try again later.'),
            ),
          );
        }
        if (error.code == 'operation-not-allowed') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Operation not allowed by the administrator. Contact support.'),
            ),
          );
        }
        if (error.code == 'network-request-failed') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Network request failed due to poor internet connection. Try again later.'),
            ),
          );
        }
        else{
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Something went wrong. Try again later.'),
            ),
          );

        }
      }
    }
    return null;
  }

  static Future<bool> resetPassword({required String email}) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
      return true;
    } on Exception catch (e) {
      debugPrint('Error: $e');
      return false;
    }
  }

  static Future<void> signOut() async {
    await auth.signOut();
  }
}
