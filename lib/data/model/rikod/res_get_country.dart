class ResGetCountry {
  final bool isSuccess;
  final String? newtoken;
  final bool emailVerified;
  final bool paymentPaid;
  final dynamic accessUser; // null
  final bool isFree;
  final bool accountExist;
  final String message;
  final List<CountryModel> data;
  final dynamic errors;

  ResGetCountry({
    required this.isSuccess,
    this.newtoken,
    required this.emailVerified,
    required this.paymentPaid,
    this.accessUser,
    required this.isFree,
    required this.accountExist,
    required this.message,
    required this.data,
    this.errors,
  });

  factory ResGetCountry.fromJson(Map<String, dynamic> json) {
    return ResGetCountry(
      isSuccess: json['isSuccess'],
      newtoken: json['newtoken'],
      emailVerified: json['emailVerified'],
      paymentPaid: json['paymentPaid'],
      accessUser: json['accessUser'],
      isFree: json['isFree'],
      accountExist: json['accountExist'],
      message: json['message'],
      data: (json['data'] as List)
          .map((e) => CountryModel.fromJson(e))
          .toList(),
      errors: json['errors'],
    );
  }
}
class CountryModel {
  final int idCountry;
  final String countryName;
  final String? createdAt;
  final String? updatedAt;

  CountryModel({
    required this.idCountry,
    required this.countryName,
    this.createdAt,
    this.updatedAt,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      idCountry: json['id_country'],
      countryName: json['country_name'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

