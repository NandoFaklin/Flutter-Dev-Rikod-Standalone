String _str(dynamic v, [String def = '']) {
  if (v == null) return def;
  return v.toString();
}

int _int(dynamic v, [int def = 0]) {
  if (v == null) return def;
  if (v is int) return v;
  return int.tryParse(v.toString()) ?? def;
}

bool _bool(dynamic v, [bool def = false]) {
  if (v == null) return def;
  if (v is bool) return v;
  return v.toString() == 'true' || v.toString() == '1';
}

class ResGetCompanyme {
  final bool isSuccess;
  final String? newtoken;
  final bool emailVerified;
  final bool paymentPaid;
  final AccessUser accessUser;
  final bool isFree;
  final bool accountExist;
  final String message;
  final List<Company> data;
  final dynamic errors;

  ResGetCompanyme({
    required this.isSuccess,
    this.newtoken,
    required this.emailVerified,
    required this.paymentPaid,
    required this.accessUser,
    required this.isFree,
    required this.accountExist,
    required this.message,
    required this.data,
    this.errors,
  });

  factory ResGetCompanyme.fromJson(Map<String, dynamic> json) {
    return ResGetCompanyme(
      isSuccess: _bool(json['isSuccess']),
      newtoken: json['newtoken'],
      emailVerified: _bool(json['emailVerified']),
      paymentPaid: _bool(json['paymentPaid']),
      accessUser: json['accessUser'] != null
          ? AccessUser.fromJson(json['accessUser'])
          : AccessUser.empty(),
      isFree: _bool(json['isFree']),
      accountExist: _bool(json['accountExist']),
      message: _str(json['message']),
      data: (json['data'] as List? ?? [])
          .map((e) => Company.fromJson(e))
          .toList(),
      errors: json['errors'],
    );
  }
}

class AccessUser {
  final String settingLogo;
  final String settingBankAccount;
  final String settingImage;
  final String settingPaymentGateway;

  AccessUser({
    required this.settingLogo,
    required this.settingBankAccount,
    required this.settingImage,
    required this.settingPaymentGateway,
  });

  factory AccessUser.fromJson(Map<String, dynamic> json) {
    return AccessUser(
      settingLogo: _str(json['setting_logo']),
      settingBankAccount: _str(json['setting_bank_account']),
      settingImage: _str(json['setting_image']),
      settingPaymentGateway: _str(json['setting_payment_gateway']),
    );
  }

  factory AccessUser.empty() {
    return AccessUser(
      settingLogo: '',
      settingBankAccount: '',
      settingImage: '',
      settingPaymentGateway: '',
    );
  }
}
class Company {
  final int idCompany;
  final String idOrganization;
  final String idCountry;
  final String idState;
  final String idCity;
  final String idCategoryCompany;
  final String companyCode;
  final String? companyNoreg;
  final String companyName;
  final String companyEmail;
  final String companyTelp;
  final String? companyFax;
  final String? companyAddress;
  final String? companyPostcode;
  final String? companyImage;
  final String numberLisence;
  final String imageLisence;
  final String ownerName;
  final String ownerIcNumber;
  final String? imageIcNumber;
  final String ownerPhoto;
  final String? accountHolderName;
  final String? bankName;
  final String? accountNumber;
  final String? signName;
  final String? signPosition;
  final String? signImage;
  final String? qrPayment;
  final String secretKey;
  final String signaturePayment;
  final String? remarks;
  final String collectionId;
  final String companyStatus;
  final String? reasonBan;
  final String createdAt;
  final String updatedAt;
  final Country country;
  final StateModel state;
  final City city;

  Company({
    required this.idCompany,
    required this.idOrganization,
    required this.idCountry,
    required this.idState,
    required this.idCity,
    required this.idCategoryCompany,
    required this.companyCode,
    this.companyNoreg,
    required this.companyName,
    required this.companyEmail,
    required this.companyTelp,
    required this.companyFax,
    this.companyAddress,
    this.companyPostcode,
    this.companyImage,
    required this.numberLisence,
    required this.imageLisence,
    required this.ownerName,
    required this.ownerIcNumber,
    this.imageIcNumber,
    required this.ownerPhoto,
    this.accountHolderName,
    this.bankName,
    this.accountNumber,
    this.signName,
    this.signPosition,
    this.signImage,
    this.qrPayment,
    required this.secretKey,
    required this.signaturePayment,
    this.remarks,
    required this.collectionId,
    required this.companyStatus,
    this.reasonBan,
    required this.createdAt,
    required this.updatedAt,
    required this.country,
    required this.state,
    required this.city,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      idCompany: _int(json['id_company']),
      idOrganization: _str(json['id_organization']),
      idCountry: _str(json['id_country']),
      idState: _str(json['id_state']),
      idCity: _str(json['id_city']),
      idCategoryCompany: _str(json['id_category_company']),
      companyCode: _str(json['company_code']),
      companyNoreg: json['company_noreg'],
      companyName: _str(json['company_name']),
      companyEmail: _str(json['company_email']),
      companyTelp: _str(json['company_telp']),
      companyFax: json['company_fax'],
      companyAddress: json['company_address'],
      companyPostcode: json['company_postcode'],
      companyImage: json['company_image'],
      numberLisence: _str(json['number_lisence']),
      imageLisence: _str(json['image_lisence']),
      ownerName: _str(json['owner_name']),
      ownerIcNumber: _str(json['owner_ic_number']),
      imageIcNumber: json['image_ic_number'],
      ownerPhoto: _str(json['owner_photo']),
      accountHolderName: json['account_holder_name'],
      bankName: json['bank_name'],
      accountNumber: json['account_number'],
      signName: json['sign_name'],
      signPosition: json['sign_position'],
      signImage: json['sign_image'],
      qrPayment: json['qr_payment'],
      secretKey: _str(json['secret_key']),
      signaturePayment: _str(json['signature_payment']),
      remarks: json['remarks'],
      collectionId: _str(json['collection_id']),
      companyStatus: _str(json['company_status']),
      reasonBan: json['reason_ban'],
      createdAt: _str(json['created_at']),
      updatedAt: _str(json['updated_at']),
      country: json['country'] != null
          ? Country.fromJson(json['country'])
          : Country.empty(),
      state: json['state'] != null
          ? StateModel.fromJson(json['state'])
          : StateModel.empty(),
      city: json['city'] != null
          ? City.fromJson(json['city'])
          : City.empty(),
    );
  }
}
class Country {
  final int idCountry;
  final String countryName;
  final String createdAt;
  final String updatedAt;

  Country({
    required this.idCountry,
    required this.countryName,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      idCountry: _int(json['id_country']),
      countryName: _str(json['country_name']),
      createdAt: _str(json['created_at']),
      updatedAt: _str(json['updated_at']),
    );
  }

  factory Country.empty() =>
      Country(idCountry: 0, countryName: '', createdAt: '', updatedAt: '');
}

class StateModel {
  final int idState;
  final String idCountry;
  final String stateName;
  final String createdAt;
  final String updatedAt;

  StateModel({
    required this.idState,
    required this.idCountry,
    required this.stateName,
    required this.createdAt,
    required this.updatedAt,
  });

  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(
      idState: _int(json['id_state']),
      idCountry: _str(json['id_country']),
      stateName: _str(json['state_name']),
      createdAt: _str(json['created_at']),
      updatedAt: _str(json['updated_at']),
    );
  }

  factory StateModel.empty() =>
      StateModel(idState: 0, idCountry: '', stateName: '', createdAt: '', updatedAt: '');
}
class City {
  final int idCity;
  final String idState;
  final String cityName;
  final String createdAt;
  final String updatedAt;

  City({
    required this.idCity,
    required this.idState,
    required this.cityName,
    required this.createdAt,
    required this.updatedAt,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      idCity: _int(json['id_city']),
      idState: _str(json['id_state']),
      cityName: _str(json['city_name']),
      createdAt: _str(json['created_at']),
      updatedAt: _str(json['updated_at']),
    );
  }

  factory City.empty() =>
      City(idCity: 0, idState: '', cityName: '', createdAt: '', updatedAt: '');
}
