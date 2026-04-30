class ResCheckRikod {
  final bool isSuccess;
  final String? newtoken;
  final bool emailVerified;
  final bool paymentPaid;
  final String? accessUser;
  final bool isFree;
  final bool accountExist;
  final String message;
  final CheckRikodData? data;
  final dynamic errors;

  ResCheckRikod({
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

  factory ResCheckRikod.fromJson(Map<String, dynamic> json) {
    return ResCheckRikod(
      isSuccess: json['isSuccess'] ?? false,
      newtoken: json['newtoken'],
      emailVerified: json['emailVerified'] ?? false,
      paymentPaid: json['paymentPaid'] ?? false,
      accessUser: json['accessUser'],
      isFree: json['isFree'] ?? false,
      accountExist: json['accountExist'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? CheckRikodData.fromJson(json['data']) : null,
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

class CheckRikodData {
  final dynamic idUser;
  final dynamic? idPaketSubscription;
  final dynamic? idPaketSubscriptionTemp;
  final dynamic? userIcNumber;
  final dynamic? userCode;
  final dynamic? companyId;
  final String? userName;
  final String? userTelp;
  final String? userEmail;
  final String? userBirthdate;
  final String? userGender;
  final String? userAddress;
  final String? userPhoto;
  final String? cashInHand;
  final String? userStatus;
  final String? paidAt;
  final String? userExpired;
  final String? paymentStatus;
  final String? isActive;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;
  final String? reasonDelete;
  final String? emailVerifiedAt;
  final String? verificationCode;
  final String? isDatappk;
  final String? apiToken;
  final String? firebaseToken;
  final bool renewSubscribe;

  CheckRikodData({
    required this.idUser,
    this.idPaketSubscription,
    this.idPaketSubscriptionTemp,
    this.userIcNumber,
    this.userCode,
    this.companyId,
    this.userName,
    this.userTelp,
    this.userEmail,
    this.userBirthdate,
    this.userGender,
    this.userAddress,
    this.userPhoto,
    this.cashInHand,
    this.userStatus,
    this.paidAt,
    this.userExpired,
    this.paymentStatus,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.reasonDelete,
    this.emailVerifiedAt,
    this.verificationCode,
    this.isDatappk,
    this.apiToken,
    this.firebaseToken,
    required this.renewSubscribe,
  });

  factory CheckRikodData.fromJson(Map<String, dynamic> json) {
    return CheckRikodData(
      idUser: json['id_user'] ?? 0,
      idPaketSubscription: json['id_paket_subscription'],
      idPaketSubscriptionTemp: json['id_paket_subscription_temp'],
      userIcNumber: json['user_ic_number'],
      userCode: json['user_code'],
      companyId: json['company_id'],
      userName: json['user_name'],
      userTelp: json['user_telp'],
      userEmail: json['user_email'],
      userBirthdate: json['user_birthdate'],
      userGender: json['user_gender'],
      userAddress: json['user_address'],
      userPhoto: json['user_photo'],
      cashInHand: json['cash_in_hand'],
      userStatus: json['user_status'],
      paidAt: json['paid_at'],
      userExpired: json['user_expired'],
      paymentStatus: json['payment_status'],
      isActive: json['is_active'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
      reasonDelete: json['reason_delete'],
      emailVerifiedAt: json['email_verified_at'],
      verificationCode: json['verification_code'],
      isDatappk: json['is_datappk'],
      apiToken: json['api_token'],
      firebaseToken: json['firebase_token'],
      renewSubscribe: json['renew_subscribe'] ?? false,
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
      'created_at': createdAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
      'reason_delete': reasonDelete,
      'email_verified_at': emailVerifiedAt,
      'verification_code': verificationCode,
      'is_datappk': isDatappk,
      'api_token': apiToken,
      'firebase_token': firebaseToken,
      'renew_subscribe': renewSubscribe,
    };
  }
}
