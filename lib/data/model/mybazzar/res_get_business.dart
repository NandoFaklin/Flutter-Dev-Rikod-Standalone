class ResGetBusinessBazzar {
  final String status;
  final String message;
  final List<BusinessDetail> data;

  ResGetBusinessBazzar({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ResGetBusinessBazzar.fromJson(Map<String, dynamic> json) {
    return ResGetBusinessBazzar(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => BusinessDetail.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class BusinessDetail {
  final int id;
  final String idUser;
  final String nameBusiness;
  final String typeBusiness;
  final String emailBusiness;
  final String phoneNumberBusiness;
  final String idActivityBusiness;
  final String idCategoryBusiness;
  final String addressBusiness;
  final String imageBusiness;
  final DateTime createdAt;
  final DateTime updatedAt;

  BusinessDetail({
    required this.id,
    required this.idUser,
    required this.nameBusiness,
    required this.typeBusiness,
    required this.emailBusiness,
    required this.phoneNumberBusiness,
    required this.idActivityBusiness,
    required this.idCategoryBusiness,
    required this.addressBusiness,
    required this.imageBusiness,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BusinessDetail.fromJson(Map<String, dynamic> json) {
    return BusinessDetail(
      id: json['id'] ?? 0,
      idUser: json['id_user'] ?? '',
      nameBusiness: json['name_business'] ?? '',
      typeBusiness: json['type_business'] ?? '',
      emailBusiness: json['email_business'] ?? '',
      phoneNumberBusiness: json['phone_number_business'] ?? '',
      idActivityBusiness: json['id_activity_business'] ?? '',
      idCategoryBusiness: json['id_category_business'] ?? '',
      addressBusiness: json['address_business'] ?? '',
      imageBusiness: json['image_business'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_user': idUser,
      'name_business': nameBusiness,
      'type_business': typeBusiness,
      'email_business': emailBusiness,
      'phone_number_business': phoneNumberBusiness,
      'id_activity_business': idActivityBusiness,
      'id_category_business': idCategoryBusiness,
      'address_business': addressBusiness,
      'image_business': imageBusiness,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
