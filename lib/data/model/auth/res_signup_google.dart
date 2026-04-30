class ResSignUpGoogle {
  final bool isSuccess;
  final String? newtoken;
  final bool emailVerified;
  final bool paymentPaid;
  final bool isFree;
  final bool accountExist;
  final String message;
  final SignUpGoogleData data;
  final dynamic errors;

  ResSignUpGoogle({
    required this.isSuccess,
    this.newtoken,
    required this.emailVerified,
    required this.paymentPaid,
    required this.isFree,
    required this.accountExist,
    required this.message,
    required this.data,
    this.errors,
  });

  factory ResSignUpGoogle.fromJson(Map<String, dynamic> json) {
    return ResSignUpGoogle(
      isSuccess: json['isSuccess'],
      newtoken: json['newtoken'],
      emailVerified: json['emailVerified'],
      paymentPaid: json['paymentPaid'],
      isFree: json['isFree'],
      accountExist: json['accountExist'],
      message: json['message'],
      data: SignUpGoogleData.fromJson(json['data']),
      errors: json['errors'],
    );
  }
}

class SignUpGoogleData {
  final GoogleUser user;
  final GoogleCompany company;
  final String accessToken;

  SignUpGoogleData({
    required this.user,
    required this.company,
    required this.accessToken,
  });

  factory SignUpGoogleData.fromJson(Map<String, dynamic> json) {
    return SignUpGoogleData(
      user: GoogleUser.fromJson(json['user']),
      company: GoogleCompany.fromJson(json['company']),
      accessToken: json['access_token'],
    );
  }
}

class GoogleUser {
  final int idUser;
  final String userName;
  final String userEmail;
  final String authProvider;
  final String? userPhoto;
  final int companyId;

  GoogleUser({
    required this.idUser,
    required this.userName,
    required this.userEmail,
    required this.authProvider,
    this.userPhoto,
    required this.companyId,
  });

  factory GoogleUser.fromJson(Map<String, dynamic> json) {
    return GoogleUser(
      idUser: json['id_user'],
      userName: json['user_name'],
      userEmail: json['user_email'],
      authProvider: json['auth_provider'],
      userPhoto: json['user_photo'],
      companyId: json['company_id'],
    );
  }
}

class GoogleCompany {
  final int idCompany;
  final String companyName;
  final String companyEmail;
  final String companyStatus;

  GoogleCompany({
    required this.idCompany,
    required this.companyName,
    required this.companyEmail,
    required this.companyStatus,
  });

  factory GoogleCompany.fromJson(Map<String, dynamic> json) {
    return GoogleCompany(
      idCompany: json['id_company'],
      companyName: json['company_name'],
      companyEmail: json['company_email'],
      companyStatus: json['company_status'],
    );
  }
}
