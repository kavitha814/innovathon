import 'package:flutter/material.dart';

class SeekerProvider with ChangeNotifier {
  String? _fullName;
  String? _phoneNumber;
  String? _email;

  String? get fullName => _fullName;
  String? get phoneNumber => _phoneNumber;
  String? get email => _email;

  void setUserProfile({String? name, String? phone, String? email}) {
    _fullName = name;
    _phoneNumber = phone;
    _email = email;
    notifyListeners();
  }

  void clear() {
    _fullName = null;
    _phoneNumber = null;
    _email = null;
    notifyListeners();
  }
}
