class ResGetCity {
  final bool isSuccess;
  final String? newtoken;
  final bool emailVerified;
  final bool paymentPaid;
  final dynamic accessUser; // null
  final bool isFree;
  final bool accountExist;
  final String message;
  final List<CityModel> data;
  final dynamic errors;

  ResGetCity({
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

  factory ResGetCity.fromJson(Map<String, dynamic> json) {
    return ResGetCity(
      isSuccess: json['isSuccess'],
      newtoken: json['newtoken'],
      emailVerified: json['emailVerified'],
      paymentPaid: json['paymentPaid'],
      accessUser: json['accessUser'],
      isFree: json['isFree'],
      accountExist: json['accountExist'],
      message: json['message'],
      data: (json['data'] as List)
          .map((e) => CityModel.fromJson(e))
          .toList(),
      errors: json['errors'],
    );
  }
}
class CityModel {
  final int idCity;
  final String idState; // API kirim sebagai String
  final String cityName;
  final String? createdAt;
  final String? updatedAt;

  CityModel({
    required this.idCity,
    required this.idState,
    required this.cityName,
    this.createdAt,
    this.updatedAt,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      idCity: json['id_city'],
      idState: json['id_state'],
      cityName: json['city_name'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

