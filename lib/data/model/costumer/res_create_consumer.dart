class ResCreateCustomer {
  final bool success;
  final CustomerData data;

  ResCreateCustomer({
    required this.success,
    required this.data,
  });

  factory ResCreateCustomer.fromJson(Map<String, dynamic> json) {
    return ResCreateCustomer(
      success: json['success'] ?? false,
      data: CustomerData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
    };
  }
}

class CustomerData {
  final String customerImage;
  final String customerAddress;
  final String customerEmail;
  final String customerTelp;
  final dynamic idCompany;
  final String customerName;
  final String updatedAt;
  final String createdAt;
  final dynamic idCustomer;

  CustomerData({
    required this.customerImage,
    required this.customerAddress,
    required this.customerEmail,
    required this.customerTelp,
    required this.idCompany,
    required this.customerName,
    required this.updatedAt,
    required this.createdAt,
    required this.idCustomer,
  });

  factory CustomerData.fromJson(Map<String, dynamic> json) {
    return CustomerData(
      customerImage: json['customer_image'] ?? '',
      customerAddress: json['customer_address'] ?? '',
      customerEmail: json['customer_email'] ?? '',
      customerTelp: json['customer_telp'] ?? '',
      idCompany: json['id_company'] ?? '',
      customerName: json['customer_name'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      createdAt: json['created_at'] ?? '',
      idCustomer: json['id_customer'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customer_image': customerImage,
      'customer_address': customerAddress,
      'customer_email': customerEmail,
      'customer_telp': customerTelp,
      'id_company': idCompany,
      'customer_name': customerName,
      'updated_at': updatedAt,
      'created_at': createdAt,
      'id_customer': idCustomer,
    };
  }
}
