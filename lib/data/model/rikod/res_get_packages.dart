import 'dart:convert';

class ResGetPackage {
  final bool success;
  final String message;
  final PackageData? data;

  ResGetPackage({
    required this.success,
    required this.message,
    this.data,
  });

  factory ResGetPackage.fromJson(Map<String, dynamic> json) {
    return ResGetPackage(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? PackageData.fromJson(json['data'])
          : null,
    );
  }
}

class PackageData {
  final int idUser;
  final String userName;
  final String userEmail;
  final Package? package;

  PackageData({
    required this.idUser,
    required this.userName,
    required this.userEmail,
    this.package,
  });

  factory PackageData.fromJson(Map<String, dynamic> json) {
    return PackageData(
      idUser: json['id_user'] ?? 0,
      userName: json['user_name'] ?? '',
      userEmail: json['user_email'] ?? '',
      package: json['package'] != null
          ? Package.fromJson(json['package'])
          : null,
    );
  }
}

class Package {
  final int id;
  final String name;
  final List<String> description;
  final List<String> featureAvailable;
  final List<String> featureNotAvailable;
  final String statusPaket;
  final String typePaket;
  final String pricePaket;
  final String longExpire;
  final String? linkPayment;
  final String settingLogo;
  final String settingBankAccount;
  final String limitProduct;
  final String limitCategory;
  final String limitStorage;
  final String settingImage;
  final String settingPaymentGateway;
  final String transactionEcommerce;
  final String isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Package({
    required this.id,
    required this.name,
    required this.description,
    required this.featureAvailable,
    required this.featureNotAvailable,
    required this.statusPaket,
    required this.typePaket,
    required this.pricePaket,
    required this.longExpire,
    this.linkPayment,
    required this.settingLogo,
    required this.settingBankAccount,
    required this.limitProduct,
    required this.limitCategory,
    required this.limitStorage,
    required this.settingImage,
    required this.settingPaymentGateway,
    required this.transactionEcommerce,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Package.fromJson(Map<String, dynamic> json) {
    return Package(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: _parseStringList(json['description']),
      featureAvailable: _parseStringList(json['feature_available']),
      featureNotAvailable: _parseStringList(json['feature_not_available']),
      statusPaket: json['status_paket'] ?? '',
      typePaket: json['type_paket'] ?? '',
      pricePaket: json['price_paket'] ?? '',
      longExpire: json['long_expire'] ?? '',
      linkPayment: json['link_payment'],
      settingLogo: json['setting_logo'] ?? '',
      settingBankAccount: json['setting_bank_account'] ?? '',
      limitProduct: json['limit_product'] ?? '',
      limitCategory: json['limit_category'] ?? '',
      limitStorage: json['limit_storage'] ?? '',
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

  /// Convert string JSON list:
  /// "[\"A\",\"B\"]" → List<String>
  static List<String> _parseStringList(dynamic value) {
    if (value == null || value.toString().isEmpty) {
      return [];
    }

    try {
      final decoded = json.decode(value);
      return List<String>.from(decoded);
    } catch (_) {
      return [];
    }
  }
}
