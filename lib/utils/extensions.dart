import 'package:flutter/material.dart';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import 'MorningColor.dart';


extension Navigation on BuildContext {
  void navigation(String route, {bool popBackStack = false, dynamic argument}) {
    if (popBackStack) {
      Navigator.of(this).popAndPushNamed(route, arguments: argument);
    } else {
      Navigator.of(this).pushNamed(route, arguments: argument);
    }
  }

  void popNavigation({dynamic argument}) {
    Navigator.of(this).pop(argument);
  }
  void clearStackAndNavigate(String route, {dynamic argument}) {
    Navigator.of(this).pushNamedAndRemoveUntil(
      route,
          (Route<dynamic> route) => false,
      arguments: argument,
    );
  }
}

extension SnackbarExtension on BuildContext {
  void showSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 2),
    bool? isSuccess = false,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor:
            (isSuccess ?? false) ?   MorningColor.planGreenColor:MorningColor.red,
        duration: duration,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}


bool isValidEmail(String email) {
  final RegExp regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  return regex.hasMatch(email);
}
String _generateNonce([int length = 32]) {
  const charset =
      '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
  final rand = Random.secure();
  return List.generate(length, (_) => charset[rand.nextInt(charset.length)])
      .join();
}

String _sha256OfString(String input) {
  final bytes = utf8.encode(input);
  final digest = sha256.convert(bytes);
  return digest.toString();
}

/// Sign in / link with Apple and return a Firebase [UserCredential].
Future<UserCredential> signInWithApple() async {
  // 1️⃣  Create nonce & its SHA-256 hash.
  final rawNonce = _generateNonce();
  final hashedNonce = _sha256OfString(rawNonce);

  // 2️⃣  Trigger the Apple sign-in flow.
  final appleCredential = await SignInWithApple.getAppleIDCredential(
    scopes: [
      AppleIDAuthorizationScopes.email,
      AppleIDAuthorizationScopes.fullName,
    ],
    nonce: hashedNonce,
    // On Android or Web, you *must* provide your service identifier & redirect URI.
    webAuthenticationOptions: WebAuthenticationOptions(
      clientId: 'com.readyforunsteady.app',            // ← service ID in Apple dev portal
      redirectUri: Uri.parse(
        'https://readyforunsteady-f9065.firebaseapp.com/__/auth/handler', // ← Firebase auth callback
      ),
    ),
  );

  // 3️⃣  Build the OAuth credential for Firebase.
  final oauthCredential = OAuthProvider('apple.com').credential(
    idToken: appleCredential.identityToken,
    accessToken: appleCredential.authorizationCode,
    rawNonce: rawNonce, // <-- the *unhashed* nonce
  );

  // 4️⃣  Sign in to Firebase with the credential.
  return FirebaseAuth.instance.signInWithCredential(oauthCredential);
}


extension GroupByExtension<T> on List<T> {
  Map<K, List<T>> groupBy<K>(K Function(T) keySelector) {
    final map = <K, List<T>>{};
    for (var element in this) {
      final key = keySelector(element);
      map.putIfAbsent(key, () => []).add(element);
    }
    return map;
  }
}
