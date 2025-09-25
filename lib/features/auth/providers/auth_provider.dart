import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dishtritech_notes/features/core/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  FirebaseAuth get firebaseAuth => _firebaseAuth;

  StatusUtils _statusUtils = StatusUtils.idle;
  StatusUtils get statusUtils => _statusUtils;

  String? errorMessage;

  Future<void> signupPage(String email, String password) async {
    _statusUtils = StatusUtils.loading;
    notifyListeners();

    try {
      await _firebaseAuth.createUserWithEmailAndPassword(
          email: email, password: password);
      _statusUtils = StatusUtils.sucess;
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      _statusUtils = StatusUtils.error;
      notifyListeners();
    }
  }
}
