import 'package:flutter/material.dart';
import '../models/user.dart';

class UserProvider with ChangeNotifier {
  User? _user;

  // 📌 Getter
  User? get user => _user;

  // 📌 هل المستخدم مسجل دخول؟
  bool get isLoggedIn => _user != null;

  // 🔐 تسجيل دخول (وهمي)
  void login(String name, String email) {
    _user = User(
      id: DateTime.now().toString(),
      name: name,
      email: email,
    );

    notifyListeners();
  }

  // 🚪 تسجيل خروج
  void logout() {
    _user = null;
    notifyListeners();
  }
}
