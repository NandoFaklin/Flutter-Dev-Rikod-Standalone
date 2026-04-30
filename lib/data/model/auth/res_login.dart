class ResLogin {
  final bool isSuccess;
  final String? newToken;
  final bool emailVerified;
  final bool paymentPaid;
  final dynamic accessUser;
  final bool isFree;
  final bool accountExist;
  final String message;
  final LoginData? data;
  final dynamic errors;

  ResLogin({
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

  factory ResLogin.fromJson(Map<String, dynamic> json) {
    return ResLogin(
      isSuccess: json['isSuccess'] == true,
      newToken: json['newtoken'],
      emailVerified: json['emailVerified'] == true,
      paymentPaid: json['paymentPaid'] == true,
      accessUser: json['accessUser'],
      isFree: json['isFree'] == true,
      accountExist: json['accountExist'] == true,
      message: json['message']?.toString() ?? '',
      data: json['data'] != null ? LoginData.fromJson(json['data']) : null,
      errors: json['errors'],
    );
  }

  Map<String, dynamic> toJson() => {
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

class LoginData {
  final User? user;

  LoginData({this.user});

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'user': user?.toJson(),
  };
}

class User {
  final int idUser;
  final int? idPaketSubscription;
  final int? idPaketSubscriptionTemp;
  final String? userIcNumber;
  final String userCode;
  final dynamic companyId;
  final String userName;
  final String userTelp;
  final String userEmail;
  final String? userBirthdate;
  final String userGender;
  final String userAddress;
  final String? userPhoto;
  final String cashInHand;
  final String userStatus;
  final String? paidAt;
  final String? userExpired;
  final String paymentStatus;
  final String isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? deletedAt;
  final String? reasonDelete;
  final String? emailVerifiedAt;
  final String? verificationCode;
  final String isDatappk;
  final String? apiToken;
  final String? firebaseToken;

  User({
    required this.idUser,
    this.idPaketSubscription,
    this.idPaketSubscriptionTemp,
    this.userIcNumber,
    required this.userCode,
    required this.companyId,
    required this.userName,
    required this.userTelp,
    required this.userEmail,
    this.userBirthdate,
    required this.userGender,
    required this.userAddress,
    this.userPhoto,
    required this.cashInHand,
    required this.userStatus,
    this.paidAt,
    this.userExpired,
    required this.paymentStatus,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.reasonDelete,
    this.emailVerifiedAt,
    this.verificationCode,
    required this.isDatappk,
    this.apiToken,
    this.firebaseToken,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      idUser: int.tryParse(json['id_user']?.toString() ?? '') ?? 0,

      idPaketSubscription: json['id_paket_subscription'] != null
          ? int.tryParse(json['id_paket_subscription'].toString())
          : null,

      idPaketSubscriptionTemp: json['id_paket_subscription_temp'] != null
          ? int.tryParse(json['id_paket_subscription_temp'].toString())
          : null,

      userIcNumber: json['user_ic_number'],
      userCode: json['user_code']?.toString() ?? '',
      companyId: json['company_id']?.toString() ?? '',
      userName: json['user_name']?.toString() ?? '',
      userTelp: json['user_telp']?.toString() ?? '',
      userEmail: json['user_email']?.toString() ?? '',
      userBirthdate: json['user_birthdate'],
      userGender: json['user_gender']?.toString() ?? '',
      userAddress: json['user_address']?.toString() ?? '',
      userPhoto: json['user_photo'],
      cashInHand: json['cash_in_hand']?.toString() ?? '0',
      userStatus: json['user_status']?.toString() ?? '',
      paidAt: json['paid_at'],
      userExpired: json['user_expired'],
      paymentStatus: json['payment_status']?.toString() ?? '',
      isActive: json['is_active']?.toString() ?? '',

      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),

      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),

      deletedAt: json['deleted_at'],
      reasonDelete: json['reason_delete'],
      emailVerifiedAt: json['email_verified_at'],
      verificationCode: json['verification_code'],
      isDatappk: json['is_datappk']?.toString() ?? '',
      apiToken: json['api_token'],
      firebaseToken: json['firebase_token'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id_user': idUser,
    'id_paket_subscription': idPaketSubscription,
    'id_paket_subscription_temp': idPaketSubscriptionTemp,
    'user_ic_number': userIcNumber,
    'user_code': userCode,
    'company_id': companyId,
    'user_name': userName,
    'user_telp': userTelp,
    'user_email': userEmail,
    'user_birthdate': userBirthdate,
    'user_gender': userGender,
    'user_address': userAddress,
    'user_photo': userPhoto,
    'cash_in_hand': cashInHand,
    'user_status': userStatus,
    'paid_at': paidAt,
    'user_expired': userExpired,
    'payment_status': paymentStatus,
    'is_active': isActive,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'deleted_at': deletedAt,
    'reason_delete': reasonDelete,
    'email_verified_at': emailVerifiedAt,
    'verification_code': verificationCode,
    'is_datappk': isDatappk,
    'api_token': apiToken,
    'firebase_token': firebaseToken,
  };
}

