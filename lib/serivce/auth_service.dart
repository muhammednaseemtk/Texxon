import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<User?> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      UserCredential cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw "Authentication timed out. Check connection.",
      );

      final user = cred.user;

      if (user != null) {
        user.updateDisplayName(name.trim()).catchError((_) {});

        await _db.collection('users').doc(user.uid).set(
          UserModel(
            uid: user.uid,
            name: name.trim(),
            email: email.trim(),
          ).toMap(),
        ).timeout(
          const Duration(seconds: 10),
          onTimeout: () => throw "Database timed out. Registration partial.",
        );
      }

      return user;
    } on FirebaseAuthException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw e.toString(); 
    }
  }

  Future<User?> login({required String email, required String password}) async {
    try {
      UserCredential cred = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      return cred.user;
    } on FirebaseAuthException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw "Something went wrong";
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  String _handleError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'invalid-email':
        return 'Invalid email format.';
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'network-request-failed':
        return 'Check your internet connection.';
      default:
        return e.message ?? 'Authentication failed.';
    }
  }
}
