class ResUpdateCompany {
  final bool isSuccess;
  final String message;
  final CompanyData? data;

  ResUpdateCompany({
    required this.isSuccess,
    required this.message,
    this.data,
  });

  factory ResUpdateCompany.fromJson(Map<String, dynamic> json) {
    return ResUpdateCompany(
      isSuccess: json['isSuccess'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null && json['data'] is Map
          ? CompanyData.fromJson(json['data'])
          : null,
    );
  }
}
class CompanyData {
  final int? idUser;
  final String? companyName;
  final String? numberLicense;
  final int? idCategoryCompany;
  final String? companyTelp;
  final String? companyAddress;
  final String? companyPostcode;
  final int? idCity;
  final int? idState;
  final int? idCountry;
  final String? ownerName;
  final String? companyEmail;
  final String? signName;
  final String? signPosition;
  final String? companyImage;

  CompanyData({
    this.idUser,
    this.companyName,
    this.numberLicense,
    this.idCategoryCompany,
    this.companyTelp,
    this.companyAddress,
    this.companyPostcode,
    this.idCity,
    this.idState,
    this.idCountry,
    this.ownerName,
    this.companyEmail,
    this.signName,
    this.signPosition,
    this.companyImage,
  });

  factory CompanyData.fromJson(Map<String, dynamic> json) {
    return CompanyData(
      idUser: json['id_user'],
      companyName: json['company_name'],
      numberLicense: json['number_lisence'],
      idCategoryCompany: json['id_category_company'],
      companyTelp: json['company_telp'],
      companyAddress: json['company_address'],
      companyPostcode: json['company_postcode'],
      idCity: json['id_city'],
      idState: json['id_state'],
      idCountry: json['id_country'],
      ownerName: json['owner_name'],
      companyEmail: json['company_email'],
      signName: json['sign_name'],
      signPosition: json['sign_position'],
      companyImage: json['company_image'],
    );
  }
}
