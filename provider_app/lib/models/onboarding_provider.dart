import 'package:flutter/material.dart';
import 'dart:io';

class OnboardingProvider extends ChangeNotifier {
  // Verification states
  bool _isLicenseVerified = false;
  bool _isProfilePhotoUploaded = false;
  bool _isAadhaarVerified = false;
  bool _isContactInfoCompleted = false;

  // Data fields
  String? licenseName;
  String? licenseNumber;
  File? licenseImage;

  File? profilePhoto;

  String? aadhaarName;
  String? aadhaarNumber;
  File? aadhaarImage;

  String? fullName;
  String? email;
  String? building;
  String? street;
  String? pincode;
  String? state;
  String? city;
  String? phoneNumber;

  // Selection
  String? selectedProfession;
  List<String> selectedServices = [];

  bool get isLicenseVerified => _isLicenseVerified;
  bool get isProfilePhotoUploaded => _isProfilePhotoUploaded;
  bool get isAadhaarVerified => _isAadhaarVerified;
  bool get isContactInfoCompleted => _isContactInfoCompleted;

  void completeLicenseVerification({required String name, required String number, required File image}) {
    licenseName = name;
    licenseNumber = number;
    licenseImage = image;
    _isLicenseVerified = true;
    notifyListeners();
  }

  void completeProfilePhotoUpload(File image) {
    profilePhoto = image;
    _isProfilePhotoUploaded = true;
    notifyListeners();
  }

  void completeAadhaarVerification({required String name, required String number, required File image}) {
    aadhaarName = name;
    aadhaarNumber = number;
    aadhaarImage = image;
    _isAadhaarVerified = true;
    notifyListeners();
  }

  void completeContactInfo({
    required String name,
    required String phone,
    required String bld,
    required String str,
    required String pin,
    required String st,
    required String ct,
  }) {
    fullName = name;
    phoneNumber = phone;
    building = bld;
    street = str;
    pincode = pin;
    state = st;
    city = ct;
    _isContactInfoCompleted = true;
    notifyListeners();
  }

  void setProfession(String profession) {
    selectedProfession = profession;
    notifyListeners();
  }

  void setServices(List<String> services) {
    selectedServices = services;
    notifyListeners();
  }

  bool isAllVerified(bool isElectrician) {
    if (isElectrician) {
      return _isLicenseVerified &&
          _isProfilePhotoUploaded &&
          _isAadhaarVerified &&
          _isContactInfoCompleted;
    } else {
      return _isProfilePhotoUploaded &&
          _isAadhaarVerified &&
          _isContactInfoCompleted;
    }
  }
}
