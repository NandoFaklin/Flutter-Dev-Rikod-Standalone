class ResSendVerify {
  final bool isSuccess;
  final String? newtoken;
  final bool emailVerified;
  final bool paymentPaid;
  final dynamic accessUser;
  final bool isFree;
  final bool accountExist;
  final String message;
  final VerifyData? data;
  final dynamic errors;

  ResSendVerify({
    required this.isSuccess,
    this.newtoken,
    required this.emailVerified,
    required this.paymentPaid,
    this.accessUser,
    required this.isFree,
    required this.accountExist,
    required this.message,
    this.data,
    this.errors,
  });

  factory ResSendVerify.fromJson(Map<String, dynamic> json) {
    return ResSendVerify(
      isSuccess: json['isSuccess'] ?? false,
      newtoken: json['newtoken'],
      emailVerified: json['emailVerified'] ?? false,
      paymentPaid: json['paymentPaid'] ?? false,
      accessUser: json['accessUser'],
      isFree: json['isFree'] ?? false,
      accountExist: json['accountExist'] ?? false,
      message: json['message'] ?? '',
      data:
      json['data'] != null ? VerifyData.fromJson(json['data']) : null,
      errors: json['errors'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isSuccess': isSuccess,
      'newtoken': newtoken,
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
class VerifyData {
  final VerifyUser user;

  VerifyData({required this.user});

  factory VerifyData.fromJson(Map<String, dynamic> json) {
    return VerifyData(
      user: VerifyUser.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
    };
  }
}

class VerifyUser {
  final int idUser;
  final dynamic idPaketSubscription;
  final dynamic idPaketSubscriptionTemp;
  final dynamic userIcNumber;
  final String userCode;
  final String companyId;
  final String userName;
  final String userTelp;
  final String userEmail;
  final dynamic googleId;
  final String authProvider;
  final String userBirthdate;
  final String userGender;
  final String userAddress;
  final dynamic userPhoto;
  final String cashInHand;
  final String userStatus;
  final dynamic paidAt;
  final dynamic userExpired;
  final String paymentStatus;
  final String isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final dynamic deletedAt;
  final dynamic reasonDelete;
  final DateTime? emailVerifiedAt;
  final dynamic verificationCode;
  final String isDatappk;
  final dynamic apiToken;
  final dynamic firebaseToken;

  VerifyUser({
    required this.idUser,
    this.idPaketSubscription,
    this.idPaketSubscriptionTemp,
    this.userIcNumber,
    required this.userCode,
    required this.companyId,
    required this.userName,
    required this.userTelp,
    required this.userEmail,
    this.googleId,
    required this.authProvider,
    required this.userBirthdate,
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

  factory VerifyUser.fromJson(Map<String, dynamic> json) {
    return VerifyUser(
      idUser: json['id_user'],
      idPaketSubscription: json['id_paket_subscription'],
      idPaketSubscriptionTemp: json['id_paket_subscription_temp'],
      userIcNumber: json['user_ic_number'],
      userCode: json['user_code'] ?? '',
      companyId: json['company_id'] ?? '',
      userName: json['user_name'] ?? '',
      userTelp: json['user_telp'] ?? '',
      userEmail: json['user_email'] ?? '',
      googleId: json['google_id'],
      authProvider: json['auth_provider'] ?? '',
      userBirthdate: json['user_birthdate'] ?? '',
      userGender: json['user_gender'] ?? '',
      userAddress: json['user_address'] ?? '',
      userPhoto: json['user_photo'],
      cashInHand: json['cash_in_hand'] ?? '0',
      userStatus: json['user_status'] ?? '',
      paidAt: json['paid_at'],
      userExpired: json['user_expired'],
      paymentStatus: json['payment_status'] ?? '',
      isActive: json['is_active'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      deletedAt: json['deleted_at'],
      reasonDelete: json['reason_delete'],
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.parse(json['email_verified_at'])
          : null,
      verificationCode: json['verification_code'],
      isDatappk: json['is_datappk'] ?? '',
      apiToken: json['api_token'],
      firebaseToken: json['firebase_token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_user': idUser,
      'id_paket_subscription': idPaketSubscription,
      'id_paket_subscription_temp': idPaketSubscriptionTemp,
      'user_ic_number': userIcNumber,
      'user_code': userCode,
      'company_id': companyId,
      'user_name': userName,
      'user_telp': userTelp,
      'user_email': userEmail,
      'google_id': googleId,
      'auth_provider': authProvider,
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
      'email_verified_at': emailVerifiedAt?.toIso8601String(),
      'verification_code': verificationCode,
      'is_datappk': isDatappk,
      'api_token': apiToken,
      'firebase_token': firebaseToken,
    };
  }
}

