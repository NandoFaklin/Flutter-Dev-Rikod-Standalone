class ResPostProduct {
  final bool isSuccess;
  final String? newToken;
  final bool? emailVerified;
  final bool? paymentPaid;
  final String? accessUser;
  final bool? isFree;
  final bool? accountExist;
  final String message;
  final dynamic data;
  final dynamic errors;

  ResPostProduct({
    required this.isSuccess,
    this.newToken,
    this.emailVerified,
    this.paymentPaid,
    this.accessUser,
    this.isFree,
    this.accountExist,
    required this.message,
    this.data,
    this.errors,
  });

  factory ResPostProduct.fromJson(Map<String, dynamic> json) {
    return ResPostProduct(
      isSuccess: json['isSuccess'],
      newToken: json['newtoken'],
      emailVerified: json['emailVerified'],
      paymentPaid: json['paymentPaid'],
      accessUser: json['accessUser'],
      isFree: json['isFree'],
      accountExist: json['accountExist'],
      message: json['message'],
      data: json['data'],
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
    'data': data,
    'errors': errors,
  };
}
