import 'package:flutter/foundation.dart';

class AuthProvider with ChangeNotifier {
  int? _userId;
  String? _userName;
  String? _userEmail;
  bool _isAdmin = false;
  bool _isLoading = true;

  int? get userId => _userId;
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  bool get isAdmin => _isAdmin;
  bool get isLoggedIn => _userId != null;
  bool get isLoading => _isLoading;

  Future<void> checkAuthStatus() async {
    await Future.delayed(Duration(seconds: 1));

    _isLoading = false;
    notifyListeners();
  }

  void login(int userId, String userName, String userEmail, {bool isAdmin = false}) {
    _userId = userId;
    _userName = userName;
    _userEmail = userEmail;
    _isAdmin = isAdmin;
    _isLoading = false;
    notifyListeners();
  }

  void adminLogin(int userId, String userName, String userEmail) {
    login(userId, userName, userEmail, isAdmin: true);
  }

  void userLogin(int userId, String userName, String userEmail) {
    login(userId, userName, userEmail, isAdmin: false);
  }

  void logout() {
    _userId = null;
    _userName = null;
    _userEmail = null;
    _isAdmin = false;
    _isLoading = false;
    notifyListeners();
  }

  void initialize() {
    checkAuthStatus();
  }

  void updateProfile(String newName, String newEmail) {
    _userName = newName;
    _userEmail = newEmail;
    notifyListeners();
  }

  bool canPerformAdminAction() {
    return isLoggedIn && isAdmin;
  }

  String get userRole {
    if (!isLoggedIn) return "زائر";
    return isAdmin ? "مسؤول" : "مستخدم";
  }

  Map<String, dynamic> getUserInfo() {
    return {
      'id': _userId,
      'name': _userName,
      'email': _userEmail,
      'isAdmin': _isAdmin,
      'isLoggedIn': isLoggedIn,
    };
  }
}