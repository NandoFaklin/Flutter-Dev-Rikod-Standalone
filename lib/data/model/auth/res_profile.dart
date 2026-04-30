// Tambahkan submodel untuk objek nested
class SubData {
  final int? id;
  final String? name;

  SubData({this.id, this.name});

  factory SubData.fromJson(Map<String, dynamic>? json) {
    if (json == null) return SubData();
    return SubData(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
  };
}

// Model untuk data profile
class ProfileData {
  final int id;
  final String fullname;
  final String email;
  final String phoneNumber;
  final String? photoProfile;
  final String noAhli;
  final String activeAt;
  final String qrCodeUrl;
  final String linKadDigital;
  final String nameOfBusiness;
  final String lesenNiaga;
  final String akaunBank;
  final String walletBalance;
  final String statusPerkeso;
  final int idUserRikod;
  final int idCompany;
  final int idMybazzar;
  final String companyCode;
  final num percentageCourse;
  final String lavel;
  final int totalJoinCourse;
  final dynamic ispremium;
  final String categoryPackage;

  // Tambahan dari JSON baru
  final String postcode;
  final String address;
  final String nameBusiness;
  final String emailBusiness;
  final String? phoneNumberBusiness;
  final String? businessAddress;
  final String? bussinesRegisterDate;

  final SubData? nation;
  final SubData? gender;
  final SubData? religion;
  final SubData? maritalStatus;
  final SubData? statusNative;
  final SubData? state;
  final SubData? city;
  final SubData? statusEducation;
  final SubData? villageGuests;
  final SubData? businessType;
  final SubData? businessActivity;
  final SubData? study;
  final SubData? categoryPeniagaan;
  final SubData? pbt;

  ProfileData({
    required this.id,
    required this.fullname,
    required this.email,
    required this.phoneNumber,
    this.photoProfile,
    required this.noAhli,
    required this.activeAt,
    required this.qrCodeUrl,
    required this.linKadDigital,
    required this.nameOfBusiness,
    required this.lesenNiaga,
    required this.akaunBank,
    required this.walletBalance,
    required this.statusPerkeso,
    required this.idUserRikod,
    required this.idCompany,
    required this.idMybazzar,
    required this.companyCode,
    required this.percentageCourse,
    required this.lavel,
    required this.totalJoinCourse,
    required this.categoryPackage,
    required this.ispremium,
    // tambahan
    this.postcode = '',
    this.address = '',
    this.nameBusiness = '',
    this.emailBusiness = '',
    this.phoneNumberBusiness,
    this.businessAddress,
    this.bussinesRegisterDate,
    this.nation,
    this.gender,
    this.religion,
    this.maritalStatus,
    this.statusNative,
    this.state,
    this.city,
    this.statusEducation,
    this.villageGuests,
    this.businessType,
    this.businessActivity,
    this.study,
    this.categoryPeniagaan,
    this.pbt,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      id: json['id'] ?? 0,
      fullname: json['fullname'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      photoProfile: json['photo_profile'],
      noAhli: json['no_ahli'] ?? '',
      activeAt: json['active_at'] ?? '',
      qrCodeUrl: json['qr_code_url'] ?? '',
      linKadDigital: json['link_kad_digital'] ?? '',
      nameOfBusiness: json['name_of_business'] ?? json['business_name'] ?? '',
      lesenNiaga: json['lesen_niaga'] ?? json['business_license_no'] ?? '',
      akaunBank: json['akaun_bank'] ?? '',
      walletBalance: json['wallet_balance']?.toString() ?? '0',
      statusPerkeso: json['status_perkeso'] ?? '',
      idUserRikod: json['id_user_rikod'] ?? 0,
      idMybazzar: json['id_user_mybzar'] ?? 0,
      idCompany: json['id_company'] ?? 0,
      companyCode: json['company_code'] ?? '',
      percentageCourse: json['percentage_course'] ?? 0,
      lavel: json['lavel'] ?? '',
      totalJoinCourse: json['total_join_course'] ?? 0,
      categoryPackage: json['category_package']?.toString() ?? '',
      ispremium: json['is_premium']?.toString() ?? '',

      // field baru
      postcode: json['postcode'] ?? '',
      address: json['address'] ?? '',
      nameBusiness: json['name_business'] ?? '',
      emailBusiness: json['email_business'] ?? '',
      phoneNumberBusiness: json['phone_number_business'],
      businessAddress: json['business_address'],
      bussinesRegisterDate: json['bussines_register_date'],

      // nested object
      nation: SubData.fromJson(json['nation']),
      gender: SubData.fromJson(json['gender']),
      religion: SubData.fromJson(json['religion']),
      maritalStatus: SubData.fromJson(json['marital_status']),
      statusNative: SubData.fromJson(json['status_native']),
      state: SubData.fromJson(json['state']),
      city: SubData.fromJson(json['city']),
      statusEducation: SubData.fromJson(json['status_education']),
      villageGuests: SubData.fromJson(json['village_guests']),
      businessType: SubData.fromJson(json['business_type']),
      businessActivity: SubData.fromJson(json['business_activity']),
      study: SubData.fromJson(json['study']),
      categoryPeniagaan: SubData.fromJson(json['category_peniagaan']),
      pbt: SubData.fromJson(json['pbt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullname': fullname,
      'email': email,
      'phone_number': phoneNumber,
      'photo_profile': photoProfile,
      'no_ahli': noAhli,
      'active_at': activeAt,
      'qr_code_url': qrCodeUrl,
      'link_kad_digital': linKadDigital,
      'name_of_business': nameOfBusiness,
      'lesen_niaga': lesenNiaga,
      'akaun_bank': akaunBank,
      'wallet_balance': walletBalance,
      'status_perkeso': statusPerkeso,
      'id_user_rikod': idUserRikod,
      'id_company': idCompany,
      'id_user_mybzar': idMybazzar,
      'company_code': companyCode,
      'percentage_course': percentageCourse,
      'lavel': lavel,
      'total_join_course': totalJoinCourse,
      'category_package': categoryPackage,

      // tambahan baru
      'postcode': postcode,
      'address': address,
      'name_business': nameBusiness,
      'email_business': emailBusiness,
      'phone_number_business': phoneNumberBusiness,
      'business_address': businessAddress,
      'bussines_register_date': bussinesRegisterDate,
      'nation': nation?.toJson(),
      'gender': gender?.toJson(),
      'religion': religion?.toJson(),
      'marital_status': maritalStatus?.toJson(),
      'status_native': statusNative?.toJson(),
      'state': state?.toJson(),
      'city': city?.toJson(),
      'status_education': statusEducation?.toJson(),
      'village_guests': villageGuests?.toJson(),
      'business_type': businessType?.toJson(),
      'business_activity': businessActivity?.toJson(),
      'study': study?.toJson(),
      'category_peniagaan': categoryPeniagaan?.toJson(),
      'pbt': pbt?.toJson(),
    };
  }
}

// Model untuk response API
class ResGetProfile {
  final bool success;
  final String message;
  final ProfileData data;

  ResGetProfile({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetProfile.fromJson(Map<String, dynamic> json) {
    return ResGetProfile(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: ProfileData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data.toJson(),
  };
}
