class ResSendOtp {
  final bool isSuccess;
  final String? newtoken;
  final bool emailVerified;
  final bool paymentPaid;
  final dynamic accessUser;
  final bool isFree;
  final bool accountExist;
  final String message;
  final dynamic data;
  final dynamic errors;

  ResSendOtp({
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

  factory ResSendOtp.fromJson(Map<String, dynamic> json) {
    return ResSendOtp(
      isSuccess: json['isSuccess'] ?? false,
      newtoken: json['newtoken'],
      emailVerified: json['emailVerified'] ?? false,
      paymentPaid: json['paymentPaid'] ?? false,
      accessUser: json['accessUser'],
      isFree: json['isFree'] ?? false,
      accountExist: json['accountExist'] ?? false,
      message: json['message'] ?? '',
      data: json['data'],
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
      'data': data,
      'errors': errors,
    };
  }
}
