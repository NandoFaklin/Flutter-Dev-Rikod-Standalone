// model_business_type.dart

class ResGetBusinessType {
  final bool success;
  final String message;
  final List<BusinessType> data;

  ResGetBusinessType({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetBusinessType.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<BusinessType> businessList = list.map((i) => BusinessType.fromJson(i)).toList();

    return ResGetBusinessType(
      success: json['success'],
      message: json['message'],
      data: businessList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class BusinessType {
  final int idBusinessType;
  final String businessType;

  BusinessType({
    required this.idBusinessType,
    required this.businessType,
  });

  factory BusinessType.fromJson(Map<String, dynamic> json) {
    return BusinessType(
      idBusinessType: json['id_business_type'],
      businessType: json['business_type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_business_type': idBusinessType,
      'business_type': businessType,
    };
  }
}
