class ResGetPackages {
  final bool success;
  final String message;
  final List<PackageData> data;

  ResGetPackages({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetPackages.fromJson(Map<String, dynamic> json) {
    return ResGetPackages(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PackageData.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "success": success,
      "message": message,
      "data": data.map((e) => e.toJson()).toList(),
    };
  }
}

class PackageData {
  final int id;
  final String name;
  final String? description;
  final String? featureAvailable;
  final String? featureNotAvailable;
  final String statusPaket;
  final String typePaket;
  final String pricePaket;
  final String longExpire;
  final String? linkPayment;
  final String settingLogo;
  final String settingBankAccount;
  final dynamic? limitProduct;
  final dynamic? limitCategory;
  final dynamic? limitStorage;
  final String settingImage;
  final String settingPaymentGateway;
  final String transactionEcommerce;
  final String isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  PackageData({
    required this.id,
    required this.name,
    this.description,
    this.featureAvailable,
    this.featureNotAvailable,
    required this.statusPaket,
    required this.typePaket,
    required this.pricePaket,
    required this.longExpire,
    this.linkPayment,
    required this.settingLogo,
    required this.settingBankAccount,
    this.limitProduct,
    this.limitCategory,
    this.limitStorage,
    required this.settingImage,
    required this.settingPaymentGateway,
    required this.transactionEcommerce,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory PackageData.fromJson(Map<String, dynamic> json) {
    return PackageData(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description']?.toString(),
      featureAvailable: json['feature_available']?.toString(),
      featureNotAvailable: json['feature_not_available']?.toString(),
      statusPaket: json['status_paket'] ?? '',
      typePaket: json['type_paket'] ?? '',
      pricePaket: json['price_paket']?.toString() ?? '0',
      longExpire: json['long_expire']?.toString() ?? '0',
      linkPayment: json['link_payment']?.toString(),
      settingLogo: json['setting_logo'] ?? '',
      settingBankAccount: json['setting_bank_account'] ?? '',
      limitProduct: json['limit_product'],
      limitCategory: json['limit_category'],
      limitStorage: json['limit_storage'],
      settingImage: json['setting_image'] ?? '',
      settingPaymentGateway: json['setting_payment_gateway'] ?? '',
      transactionEcommerce: json['transaction_ecommerce'] ?? '',
      isActive: json['is_active'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "feature_available": featureAvailable,
      "feature_not_available": featureNotAvailable,
      "status_paket": statusPaket,
      "type_paket": typePaket,
      "price_paket": pricePaket,
      "long_expire": longExpire,
      "link_payment": linkPayment,
      "setting_logo": settingLogo,
      "setting_bank_account": settingBankAccount,
      "limit_product": limitProduct,
      "limit_category": limitCategory,
      "limit_storage": limitStorage,
      "setting_image": settingImage,
      "setting_payment_gateway": settingPaymentGateway,
      "transaction_ecommerce": transactionEcommerce,
      "is_active": isActive,
      "created_at": createdAt?.toIso8601String(),
      "updated_at": updatedAt?.toIso8601String(),
    };
  }
}
