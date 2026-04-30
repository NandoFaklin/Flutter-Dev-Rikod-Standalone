class ResPostBusiness {
  final String status;
  final BusinessDetail message;
  final String data;

  ResPostBusiness({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ResPostBusiness.fromJson(Map<String, dynamic> json) {
    return ResPostBusiness(
      status: json['status'] ?? '',
      message: BusinessDetail.fromJson(json['message']),
      data: json['data'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message.toJson(),
      'data': data,
    };
  }
}

class BusinessDetail {
  final dynamic id;
  final dynamic idUser;
  final String nameBusiness;
  final String typeBusiness;
  final String imageBusiness;
  final String emailBusiness;
  final String phoneNumberBusiness;
  final String idActivityBusiness;
  final String idCategoryBusiness;
  final String addressBusiness;
  final DateTime createdAt;
  final DateTime updatedAt;

  BusinessDetail({
    required this.id,
    required this.idUser,
    required this.nameBusiness,
    required this.typeBusiness,
    required this.imageBusiness,
    required this.emailBusiness,
    required this.phoneNumberBusiness,
    required this.idActivityBusiness,
    required this.idCategoryBusiness,
    required this.addressBusiness,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BusinessDetail.fromJson(Map<String, dynamic> json) {
    return BusinessDetail(
      id: json['id'] ?? 0,
      idUser: json['id_user'] ?? 0,
      nameBusiness: json['name_business'] ?? '',
      typeBusiness: json['type_business'] ?? '',
      imageBusiness: json['image_business'] ?? '',
      emailBusiness: json['email_business'] ?? '',
      phoneNumberBusiness: json['phone_number_business'] ?? '',
      idActivityBusiness: json['id_activity_business'] ?? '',
      idCategoryBusiness: json['id_category_business'] ?? '',
      addressBusiness: json['address_business'] ?? '',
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
      'image_business': imageBusiness,
      'email_business': emailBusiness,
      'phone_number_business': phoneNumberBusiness,
      'id_activity_business': idActivityBusiness,
      'id_category_business': idCategoryBusiness,
      'address_business': addressBusiness,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
