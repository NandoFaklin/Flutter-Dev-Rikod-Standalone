class ResSearchCustomer {
  final bool isSuccess;
  final String? newToken;
  final bool emailVerified;
  final bool paymentPaid;
  final dynamic accessUser;
  final bool isFree;
  final bool accountExist;
  final String message;
  final List<CustomerData> data;
  final dynamic errors;

  ResSearchCustomer({
    required this.isSuccess,
    this.newToken,
    required this.emailVerified,
    required this.paymentPaid,
    this.accessUser,
    required this.isFree,
    required this.accountExist,
    required this.message,
    required this.data,
    this.errors,
  });

  factory ResSearchCustomer.fromJson(Map<String, dynamic> json) {
    return ResSearchCustomer(
      isSuccess: json['isSuccess'] ?? false,
      newToken: json['newtoken'],
      emailVerified: json['emailVerified'] ?? false,
      paymentPaid: json['paymentPaid'] ?? false,
      accessUser: json['accessUser'],
      isFree: json['isFree'] ?? false,
      accountExist: json['accountExist'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((item) => CustomerData.fromJson(item))
          .toList(),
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
      'data': data.map((e) => e.toJson()).toList(),
      'errors': errors,
    };
  }
}

class CustomerData {
  final int idCustomer;
  final int idCompany;
  final String customerName;
  final String customerTelp;
  final String customerEmail;
  final String customerAddress;
  final String customerImage;
  final String createdAt;
  final String updatedAt;

  CustomerData({
    required this.idCustomer,
    required this.idCompany,
    required this.customerName,
    required this.customerTelp,
    required this.customerEmail,
    required this.customerAddress,
    required this.customerImage,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CustomerData.fromJson(Map<String, dynamic> json) {
    return CustomerData(
      idCustomer: json['id_customer'] ?? 0,
      idCompany: json['id_company'] ?? 0,
      customerName: json['customer_name'] ?? '',
      customerTelp: json['customer_telp'] ?? '',
      customerEmail: json['customer_email'] ?? '',
      customerAddress: json['customer_address'] ?? '',
      customerImage: json['customer_image'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_customer': idCustomer,
      'id_company': idCompany,
      'customer_name': customerName,
      'customer_telp': customerTelp,
      'customer_email': customerEmail,
      'customer_address': customerAddress,
      'customer_image': customerImage,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
