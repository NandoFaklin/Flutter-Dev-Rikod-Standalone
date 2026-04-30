class ResGetCompany {
  final bool isSuccess;
  final String? newtoken;
  final bool emailVerified;
  final bool paymentPaid;
  final AccessUser? accessUser;
  final bool isFree;
  final bool accountExist;
  final String? message;
  final List<Company>? data;
  final dynamic errors;

  ResGetCompany({
    required this.isSuccess,
    this.newtoken,
    required this.emailVerified,
    required this.paymentPaid,
    this.accessUser,
    required this.isFree,
    required this.accountExist,
    this.message,
    this.data,
    this.errors,
  });

  factory ResGetCompany.fromJson(Map<String, dynamic> json) {
    return ResGetCompany(
      isSuccess: json['isSuccess'] ?? false,
      newtoken: json['newtoken'],
      emailVerified: json['emailVerified'] ?? false,
      paymentPaid: json['paymentPaid'] ?? false,
      accessUser: json['accessUser'] != null
          ? AccessUser.fromJson(json['accessUser'])
          : null,
      isFree: json['isFree'] ?? false,
      accountExist: json['accountExist'] ?? false,
      message: json['message'],
      data: json['data'] != null
          ? List<Company>.from(
        json['data'].map((x) => Company.fromJson(x)),
      )
          : null,
      errors: json['errors'],
    );
  }

  Map<String, dynamic> toJson() => {
    'isSuccess': isSuccess,
    'newtoken': newtoken,
    'emailVerified': emailVerified,
    'paymentPaid': paymentPaid,
    'accessUser': accessUser?.toJson(),
    'isFree': isFree,
    'accountExist': accountExist,
    'message': message,
    'data': data?.map((x) => x.toJson()).toList(),
    'errors': errors,
  };
}

class AccessUser {
  final String? settingLogo;
  final String? settingBankAccount;
  final String? settingImage;
  final String? settingPaymentGateway;

  AccessUser({
    this.settingLogo,
    this.settingBankAccount,
    this.settingImage,
    this.settingPaymentGateway,
  });

  factory AccessUser.fromJson(Map<String, dynamic> json) => AccessUser(
    settingLogo: json['setting_logo'],
    settingBankAccount: json['setting_bank_account'],
    settingImage: json['setting_image'],
    settingPaymentGateway: json['setting_payment_gateway'],
  );

  Map<String, dynamic> toJson() => {
    'setting_logo': settingLogo,
    'setting_bank_account': settingBankAccount,
    'setting_image': settingImage,
    'setting_payment_gateway': settingPaymentGateway,
  };
}

class Company {
  final dynamic idCompany;
  final dynamic? idOrganization;
  final dynamic? idCountry;
  final dynamic? idState;
  final dynamic? idCity;
  final dynamic? idCategoryCompany;
  final String? companyCode;
  final String? companyNoreg;
  final String? companyName;
  final String? companyEmail;
  final String? companyTelp;
  final String? companyFax;
  final String? companyAddress;
  final dynamic? companyPostcode;
  final String? companyImage;
  final String? numberLisence;
  final String? imageLisence;
  final String? ownerName;
  final String? ownerIcNumber;
  final String? imageIcNumber;
  final String? ownerPhoto;
  final String? accountHolderName;
  final String? bankName;
  final String? accountNumber;
  final String? signName;
  final String? signPosition;
  final String? signImage;
  final String? qrPayment;
  final String? secretKey;
  final String? signaturePayment;
  final String? remarks;
  final String? collectionId;
  final String? companyStatus;
  final String? reasonBan;
  final String? createdAt;
  final String? updatedAt;
  final Country? country;
  final StateModel? state;
  final City? city;

  Company({
    required this.idCompany,
    this.idOrganization,
    this.idCountry,
    this.idState,
    this.idCity,
    this.idCategoryCompany,
    this.companyCode,
    this.companyNoreg,
    this.companyName,
    this.companyEmail,
    this.companyTelp,
    this.companyFax,
    this.companyAddress,
    this.companyPostcode,
    this.companyImage,
    this.numberLisence,
    this.imageLisence,
    this.ownerName,
    this.ownerIcNumber,
    this.imageIcNumber,
    this.ownerPhoto,
    this.accountHolderName,
    this.bankName,
    this.accountNumber,
    this.signName,
    this.signPosition,
    this.signImage,
    this.qrPayment,
    this.secretKey,
    this.signaturePayment,
    this.remarks,
    this.collectionId,
    this.companyStatus,
    this.reasonBan,
    this.createdAt,
    this.updatedAt,
    this.country,
    this.state,
    this.city,
  });

  factory Company.fromJson(Map<String, dynamic> json) => Company(
    idCompany: json['id_company'],
    idOrganization: json['id_organization'],
    idCountry: json['id_country'],
    idState: json['id_state'],
    idCity: json['id_city'],
    idCategoryCompany: json['id_category_company'],
    companyCode: json['company_code'],
    companyNoreg: json['company_noreg'],
    companyName: json['company_name'],
    companyEmail: json['company_email'],
    companyTelp: json['company_telp'],
    companyFax: json['company_fax'],
    companyAddress: json['company_address'],
    companyPostcode: json['company_postcode'],
    companyImage: json['company_image'],
    numberLisence: json['number_lisence'],
    imageLisence: json['image_lisence'],
    ownerName: json['owner_name'],
    ownerIcNumber: json['owner_ic_number'],
    imageIcNumber: json['image_ic_number'],
    ownerPhoto: json['owner_photo'],
    accountHolderName: json['account_holder_name'],
    bankName: json['bank_name'],
    accountNumber: json['account_number'],
    signName: json['sign_name'],
    signPosition: json['sign_position'],
    signImage: json['sign_image'],
    qrPayment: json['qr_payment'],
    secretKey: json['secret_key'],
    signaturePayment: json['signature_payment'],
    remarks: json['remarks'],
    collectionId: json['collection_id'],
    companyStatus: json['company_status'],
    reasonBan: json['reason_ban'],
    createdAt: json['created_at'],
    updatedAt: json['updated_at'],
    country:
    json['country'] != null ? Country.fromJson(json['country']) : null,
    state:
    json['state'] != null ? StateModel.fromJson(json['state']) : null,
    city: json['city'] != null ? City.fromJson(json['city']) : null,
  );

  Map<String, dynamic> toJson() => {
    'id_company': idCompany,
    'id_organization': idOrganization,
    'id_country': idCountry,
    'id_state': idState,
    'id_city': idCity,
    'id_category_company': idCategoryCompany,
    'company_code': companyCode,
    'company_noreg': companyNoreg,
    'company_name': companyName,
    'company_email': companyEmail,
    'company_telp': companyTelp,
    'company_fax': companyFax,
    'company_address': companyAddress,
    'company_postcode': companyPostcode,
    'company_image': companyImage,
    'number_lisence': numberLisence,
    'image_lisence': imageLisence,
    'owner_name': ownerName,
    'owner_ic_number': ownerIcNumber,
    'image_ic_number': imageIcNumber,
    'owner_photo': ownerPhoto,
    'account_holder_name': accountHolderName,
    'bank_name': bankName,
    'account_number': accountNumber,
    'sign_name': signName,
    'sign_position': signPosition,
    'sign_image': signImage,
    'qr_payment': qrPayment,
    'secret_key': secretKey,
    'signature_payment': signaturePayment,
    'remarks': remarks,
    'collection_id': collectionId,
    'company_status': companyStatus,
    'reason_ban': reasonBan,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'country': country?.toJson(),
    'state': state?.toJson(),
    'city': city?.toJson(),
  };
}

class Country {
  final dynamic idCountry;
  final String? countryName;
  final String? createdAt;
  final String? updatedAt;

  Country({
    required this.idCountry,
    this.countryName,
    this.createdAt,
    this.updatedAt,
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
    idCountry: json['id_country'],
    countryName: json['country_name'],
    createdAt: json['created_at'],
    updatedAt: json['updated_at'],
  );

  Map<String, dynamic> toJson() => {
    'id_country': idCountry,
    'country_name': countryName,
    'created_at': createdAt,
    'updated_at': updatedAt,
  };
}

class StateModel {
  final dynamic idState;
  final dynamic? idCountry;
  final String? stateName;
  final String? createdAt;
  final String? updatedAt;

  StateModel({
    required this.idState,
    this.idCountry,
    this.stateName,
    this.createdAt,
    this.updatedAt,
  });

  factory StateModel.fromJson(Map<String, dynamic> json) => StateModel(
    idState: json['id_state'],
    idCountry: json['id_country'],
    stateName: json['state_name'],
    createdAt: json['created_at'],
    updatedAt: json['updated_at'],
  );

  Map<String, dynamic> toJson() => {
    'id_state': idState,
    'id_country': idCountry,
    'state_name': stateName,
    'created_at': createdAt,
    'updated_at': updatedAt,
  };
}

class City {
  final dynamic idCity;
  final dynamic? idState;
  final String? cityName;
  final String? createdAt;
  final String? updatedAt;

  City({
    required this.idCity,
    this.idState,
    this.cityName,
    this.createdAt,
    this.updatedAt,
  });

  factory City.fromJson(Map<String, dynamic> json) => City(
    idCity: json['id_city'],
    idState: json['id_state'],
    cityName: json['city_name'],
    createdAt: json['created_at'],
    updatedAt: json['updated_at'],
  );

  Map<String, dynamic> toJson() => {
    'id_city': idCity,
    'id_state': idState,
    'city_name': cityName,
    'created_at': createdAt,
    'updated_at': updatedAt,
  };
}
