import 'package:flutter/foundation.dart';

class ProfileProvider extends ChangeNotifier {
  String _userName = 'John Doe';
  String _userEmail = 'john.doe@example.com';

  String get userName => _userName;
  String get userEmail => _userEmail;

  void updateProfile({
    String? name,
    String? email,
  }) {
    if (name != null) _userName = name;
    if (email != null) _userEmail = email;
    notifyListeners();
  }
}

