import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'dart:math';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Auth State Stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Sign in with Email and Password
  Future<UserCredential?> signInWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      String errorMessage = _getAuthErrorMessage(e.code);
      throw errorMessage;
    } catch (e) {
      throw 'An unexpected error occurred. Please check your connection.';
    }
  }

  // Register with Email and Password
  Future<UserCredential?> registerWithEmailAndPassword(String email, String password, {String? name}) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      // Save user profile to Firestore (Background - don't block registration)
      if (userCredential.user != null) {
        // Fire and forget the Firestore update so it doesn't hang the UI
        _db.collection('users').doc(userCredential.user!.uid).set({
          'uid': userCredential.user!.uid,
          'email': email.trim(),
          'name': name?.trim() ?? '',
          'role': 'user', // Default role
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        }).catchError((e) => print('Firestore profile save error: $e'));
        
        if (name != null && name.isNotEmpty) {
          userCredential.user!.updateDisplayName(name.trim())
              .catchError((e) => print('Display name update error: $e'));
        }
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      String errorMessage = _getAuthErrorMessage(e.code);
      throw errorMessage;
    } catch (e) {
      throw 'Registration failed. Please try again.';
    }
  }

  // Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential = await _auth.signInWithCredential(credential);

      // Save/Update user profile to Firestore (Optional - don't block login if Firestore fails)
      try {
        if (userCredential.user != null) {
          final userDoc = await _db.collection('users').doc(userCredential.user!.uid).get();
          if (!userDoc.exists) {
            await _db.collection('users').doc(userCredential.user!.uid).set({
              'uid': userCredential.user!.uid,
              'email': userCredential.user!.email,
              'name': userCredential.user!.displayName ?? '',
              'role': 'user',
              'createdAt': FieldValue.serverTimestamp(),
              'updatedAt': FieldValue.serverTimestamp(),
            });
          }
        }
      } catch (firestoreError) {
        print('Warning: Could not save user profile to Firestore: $firestoreError');
        // We don't throw here so the user is still logged in
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _getAuthErrorMessage(e.code);
    } catch (e) {
      // Diagnostic Logging
      print('Google Sign-In Error: $e');
      
      if (e.toString().contains('sign_in_canceled')) {
        throw 'Sign-in canceled.';
      }
      
      if (e.toString().contains('DEVELOPER_ERROR') || e.toString().contains('10')) {
        throw 'Configuration Error (DEVELOPER_ERROR): This usually means your SHA-1 fingerprint is not registered correctly in the Firebase Console.';
      }

      throw 'Google Sign-In failed. Error: ${e.toString().split('\n').first}';
    }
  }

  // Sign in with Apple (Mocked for testing since real Apple Login requires paid membership)
  Future<UserCredential?> signInWithApple({bool isTestMode = true}) async {
    if (isTestMode) {
      // SIMULATED APPLE LOGIN FOR TESTING
      try {
        // We'll simulate a slight delay to mimic the Apple Login process
        await Future.delayed(const Duration(seconds: 1));

        // Use a test account to simulate the Firebase User
        // Note: You should enable "Email/Password" provider in Firebase Console for this to work
        final String testEmail = "apple_test_user@example.com";
        final String testPassword = "AppleTestPassword123!";

        UserCredential userCredential;
        try {
          // Try to sign in first
          userCredential = await _auth.signInWithEmailAndPassword(
            email: testEmail,
            password: testPassword,
          );
        } on FirebaseAuthException catch (e) {
          if (e.code == 'user-not-found' || e.code == 'invalid-credential') {
            // If user doesn't exist, create it (simulating first-time Apple sign-in)
            userCredential = await _auth.createUserWithEmailAndPassword(
              email: testEmail,
              password: testPassword,
            );
          } else {
            rethrow;
          }
        }

        // Update profile to look like an Apple user (Background - don't block login)
        if (userCredential.user != null) {
          // Fire and forget the Firestore check and save
          _db.collection('users').doc(userCredential.user!.uid).get().then((userDoc) {
            if (!userDoc.exists) {
              userCredential.user!.updateDisplayName("Apple Test User");
              _db.collection('users').doc(userCredential.user!.uid).set({
                'uid': userCredential.user!.uid,
                'email': testEmail,
                'name': "Apple Test User",
                'role': 'user',
                'auth_provider': 'apple_mock',
                'createdAt': FieldValue.serverTimestamp(),
                'updatedAt': FieldValue.serverTimestamp(),
              });
            }
          }).catchError((e) => print('Mock Apple Login Firestore update failed: $e'));
        }
        return userCredential;
      } catch (e) {
        print('Mock Apple Sign-In Error: $e');
        throw 'Mock Apple Sign-In failed: ${e.toString()}';
      }
    }

    // REAL APPLE LOGIN CODE (Keep this for when you get the membership)
    try {
      final rawNonce = _generateNonce();
      final nonce = _sha256ofString(rawNonce);

      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        webAuthenticationOptions: WebAuthenticationOptions(
          clientId: 'com.microlan.hok.signin',
          redirectUri: Uri.parse('https://demo1-e2e50.firebaseapp.com/__/auth/handler'),
        ),
        nonce: nonce,
      );

      final OAuthCredential credential = OAuthProvider('apple.com').credential(
        idToken: appleCredential.identityToken,
        rawNonce: rawNonce,
      );

      UserCredential userCredential = await _auth.signInWithCredential(credential);

      try {
        if (userCredential.user != null) {
          final userDoc = await _db.collection('users').doc(userCredential.user!.uid).get();
          if (!userDoc.exists) {
            String? name;
            if (appleCredential.givenName != null) {
              name = '${appleCredential.givenName} ${appleCredential.familyName ?? ''}'.trim();
            }

            await _db.collection('users').doc(userCredential.user!.uid).set({
              'uid': userCredential.user!.uid,
              'email': userCredential.user!.email,
              'name': name ?? userCredential.user!.displayName ?? '',
              'role': 'user',
              'createdAt': FieldValue.serverTimestamp(),
              'updatedAt': FieldValue.serverTimestamp(),
            });
          }
        }
      } catch (e) {
        print('Firestore Apple login update failed: $e');
      }

      return userCredential;
    } catch (e) {
      print('Apple Sign-In Error: $e');
      if (e.toString().contains('Canceled')) throw 'Sign-in canceled.';
      throw 'Apple Sign-In failed. Please ensure you have configured your Apple Developer account.';
    }
  }

  String _generateNonce([int length = 32]) {
    const charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)]).join();
  }

  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
    } catch (e) {
      rethrow;
    }
  }

  // Password Reset
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw _getAuthErrorMessage(e.code);
    } catch (e) {
      throw 'Could not send password reset email.';
    }
  }

  // Update Profile
  Future<void> updateProfile({String? name}) async {
    try {
      final user = _auth.currentUser;
      if (user == null) throw 'No user is currently signed in.';

      if (name != null && name.isNotEmpty) {
        // Update Firebase Auth Display Name
        await user.updateDisplayName(name.trim());

        // Update Firestore User Document
        await _db.collection('users').doc(user.uid).update({
          'name': name.trim(),
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      throw 'Failed to update profile. Please try again.';
    }
  }

  String _getAuthErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'The password is too weak. Please use a stronger password.';
      case 'operation-not-allowed':
        return 'Auth provider not enabled in Firebase Console.';
      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';
      default:
        return 'An authentication error occurred ($code).';
    }
  }
}

