class ResRegister {
  final bool isSuccess;
  final String? newToken;
  final bool emailVerified;
  final bool paymentPaid;
  final dynamic accessUser;
  final bool isFree;
  final bool accountExist;
  final String message;
  final RegisterData? data;
  final dynamic errors;

  ResRegister({
    required this.isSuccess,
    this.newToken,
    required this.emailVerified,
    required this.paymentPaid,
    this.accessUser,
    required this.isFree,
    required this.accountExist,
    required this.message,
    this.data,
    this.errors,
  });

  factory ResRegister.fromJson(Map<String, dynamic> json) {
    return ResRegister(
      isSuccess: json['isSuccess'] ?? false,
      newToken: json['newtoken'],
      emailVerified: json['emailVerified'] ?? false,
      paymentPaid: json['paymentPaid'] ?? false,
      accessUser: json['accessUser'],
      isFree: json['isFree'] ?? false,
      accountExist: json['accountExist'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? RegisterData.fromJson(json['data'])
          : null,
      errors: json['errors'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isSuccess': isSuccess,
      'newtoken': newToken,
      'emailVerified': emailVerified,
      'paymentPaid': paymentPaid,
      'accessUser': accessUser,
      'isFree': isFree,
      'accountExist': accountExist,
      'message': message,
      'data': data?.toJson(),
      'errors': errors,
    };
  }
}


class RegisterData {
  final String userName;
  final String userBirthdate;
  final String userGender;
  final String userEmail;
  final String userTelp;
  final String userAddress;
  final String isDatappk;
  final String userCode;
  final int companyId;
  final String updatedAt;
  final String createdAt;
  final int idUser;

  RegisterData({
    required this.userName,
    required this.userBirthdate,
    required this.userGender,
    required this.userEmail,
    required this.userTelp,
    required this.userAddress,
    required this.isDatappk,
    required this.userCode,
    required this.companyId,
    required this.updatedAt,
    required this.createdAt,
    required this.idUser,
  });

  factory RegisterData.fromJson(Map<String, dynamic> json) {
    return RegisterData(
      userName: json['user_name'] ?? '',
      userBirthdate: json['user_birthdate'] ?? '',
      userGender: json['user_gender'] ?? '',
      userEmail: json['user_email'] ?? '',
      userTelp: json['user_telp'] ?? '',
      userAddress: json['user_address'] ?? '',
      isDatappk: json['is_datappk'] ?? '0',
      userCode: json['user_code'] ?? '',
      companyId: json['company_id'] ?? 0,
      updatedAt: json['updated_at'] ?? '',
      createdAt: json['created_at'] ?? '',
      idUser: json['id_user'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_name': userName,
      'user_birthdate': userBirthdate,
      'user_gender': userGender,
      'user_email': userEmail,
      'user_telp': userTelp,
      'user_address': userAddress,
      'is_datappk': isDatappk,
      'user_code': userCode,
      'company_id': companyId,
      'updated_at': updatedAt,
      'created_at': createdAt,
      'id_user': idUser,
    };
  }
}

