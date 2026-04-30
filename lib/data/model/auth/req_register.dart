import 'dart:io';

class RegisterRequest {
  String? userName;
  String? userBirthdate;
  String? userGender;
  String? userEmail;
  String? userPassword;
  String? confirmPassword;
  String? userTelp;
  String? userAddress;

  /// default tetap 0
  String isDatappk = "0";

  RegisterRequest({
     this.userName,
     this.userBirthdate,
     this.userGender,
     this.userEmail,
     this.userPassword,
     this.confirmPassword,
     this.userTelp,
     this.userAddress,
  });

  Map<String, dynamic> toJson() {
    return {
      "user_name": userName,
      "user_birthdate": userBirthdate,
      "user_gender": userGender,
      "user_email": userEmail,
      "user_password": userPassword,
      "c_password": confirmPassword,
      "user_telp": userTelp,
      "user_address": userAddress,
      "is_datappk": isDatappk, // selalu 0
    };
  }
}

