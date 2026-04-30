class PostBankAccountResponse {
  final bool? isSuccess;
  final String? newtoken;
  final bool? emailVerified;
  final bool? paymentPaid;
  final String? accessUser;
  final bool? isFree;
  final bool? accountExist;
  final String? message;
  final CompanyData? data;
  final dynamic errors;

  PostBankAccountResponse({
    this.isSuccess,
    this.newtoken,
    this.emailVerified,
    this.paymentPaid,
    this.accessUser,
    this.isFree,
    this.accountExist,
    this.message,
    this.data,
    this.errors,
  });

  factory PostBankAccountResponse.fromJson(Map<String, dynamic> json) {
    return PostBankAccountResponse(
      isSuccess: json['isSuccess'] as bool?,
      newtoken: json['newtoken']?.toString(),
      emailVerified: json['emailVerified'] as bool?,
      paymentPaid: json['paymentPaid'] as bool?,
      accessUser: json['accessUser']?.toString(),
      isFree: json['isFree'] as bool?,
      accountExist: json['accountExist'] as bool?,
      message: json['message']?.toString(),
      data: json['data'] != null
          ? CompanyData.fromJson(json['data'])
          : null,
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

class CompanyData {
  final String? companyName;
  final String? companyImage;

  CompanyData({
    this.companyName,
    this.companyImage,
  });

  factory CompanyData.fromJson(Map<String, dynamic> json) {
    return CompanyData(
      companyName: json['company_name']?.toString(),
      companyImage: json['company_image']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'company_name': companyName,
      'company_image': companyImage,
    };
  }
}
