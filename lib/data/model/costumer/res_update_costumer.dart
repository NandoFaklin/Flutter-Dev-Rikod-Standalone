class ResUpdateCustomer {
  final bool success;
  final CustomerData data;
  final String message;

  ResUpdateCustomer({
    required this.success,
    required this.data,
    required this.message,
  });

  factory ResUpdateCustomer.fromJson(Map<String, dynamic> json) {
    return ResUpdateCustomer(
      success: json['success'] == 'true' || json['success'] == true,
      data: CustomerData.fromJson(json['data'] ?? {}),
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
      'message': message,
    };
  }
}

class CustomerData {
  final int idCustomer;
  final dynamic idCompany;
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
