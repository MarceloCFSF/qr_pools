import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier {
  late final FirebaseAuth _auth;

  Stream<User?> get userStream => _auth.authStateChanges();

  User? _currentUser;
  User? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  AuthController({FirebaseAuth? auth}) {
    _auth = auth ?? FirebaseAuth.instance;

    _auth.authStateChanges().listen((user) {
      _currentUser = user;
      notifyListeners();
    });
  }

  Future<void> signInWithGoogle() async {
    await _auth.signInWithPopup(GoogleAuthProvider());
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
