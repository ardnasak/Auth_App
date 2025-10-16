import 'package:firebase_auth/firebase_auth.dart';

class AuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

    Stream<User?> get authStateChanges => _auth.authStateChanges();


    Future<String?> signIn ({
    required String email,
    required String password
}) async {
      try {
        await _auth.signInWithEmailAndPassword(
          email: email.trim(),
          password: password,
        );
        return null;
      } on FirebaseAuthException catch (e) {
        return _handleAuthException(e);
      }
    }

    Future<String?> register ({
    required String email,
    required String password,
})

    String _handleAuthException(FirebaseAuthException e) {
      switch (e.code) {
        case'user-not-found':
          return 'No User Found With this Email';
        case 'wrong-password':
          return 'wrong-password';
        case 'email-already-in-use':
          return 'An Account already exists with this email';
        case 'invalid-email':
          return 'The email address is invalid';
        case 'weak-password':
          return 'The Password is too week';
        case 'operation-not-allowed':
          return 'Operation not allowed. Please Contact Support';
        case 'user-disabled':
          return 'This User account has been disabled';
          default:
            return 'an error occured. Please try again';


      }
    }

}