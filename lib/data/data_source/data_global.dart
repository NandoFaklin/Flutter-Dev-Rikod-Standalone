import 'package:flutter/material.dart';

import '../model/auth/location_user.dart';

import '../model/auth/res_login.dart';
import '../model/auth/res_profile.dart';
import '../model/renewal/res_get_renewal.dart';
import '../model/rikod/res_check_rikod.dart';
import '../model/rikod/res_get_company.dart';

class DataGlobal extends ChangeNotifier {
  DataGlobal();

  User? _user;
  ResLogin? _loginData;
  ProfileData? _profileData;
  ResCheckRikod? _status;
  Company? _companyData;
  RenewalData? _renewalData;
  UserLocation? _userLocation;
  String _token = '';

  User? get user => _user;
  ResCheckRikod? get resCheckRikod => _status;
  ResLogin? get loginData => _loginData;
  ProfileData? get profileData => _profileData;
  Company? get companyDataD => _companyData;
  RenewalData? get renewalData => _renewalData;
  String get token => _token;


  UserLocation? get userLocation => _userLocation;

  void setUserLocation(UserLocation? location) {
    _userLocation = location;
    notifyListeners();
  }


  // Set token
  void setToken(String newToken) {
    _token = 'Bearer $newToken';
    notifyListeners();
  }

  // Set user data
  void setUser(User newUser) {
    _user = newUser;
    notifyListeners();
  }


  // Set check rikod data
  void setStatusRikod(ResCheckRikod? status) {
    _status = status;
    notifyListeners();
  }

  void setLoginData(ResLogin newLoginData) {
    _loginData = newLoginData;
    notifyListeners();
  }

  void setProfileData(ProfileData? newProfileData) {
    _profileData = newProfileData;
    notifyListeners();
  }
 void setRenewel(RenewalData? newRenewalData) {
    _renewalData = newRenewalData;
    notifyListeners();
  }
  void setCompanyData(Company? newCompanyData) {
    _companyData = newCompanyData;
    notifyListeners();
  }

}




final DataGlobal dataGlobal = DataGlobal();
