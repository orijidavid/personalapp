
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../auth_controller/auth_controller.dart';

class RegController {

  final FirebaseDatabase _database = FirebaseDatabase.instance;

  Future<void> registerUser(String email, String password) async {

    try {

      final User? user = await AuthController().register(
        email,
        password,
      );

      if (user == null) {
        throw Exception('Registration could not be completed.');
      }

      // Save user information in Realtime Database
      await _database.ref('users/${user.uid}').set({
        'email': email,
      });

    } on FirebaseAuthException catch (e) {

      throw Exception(
        e.message ?? 'An error occurred during registration.',
      );

    } catch (e) {

      rethrow;

    }
  }
}
