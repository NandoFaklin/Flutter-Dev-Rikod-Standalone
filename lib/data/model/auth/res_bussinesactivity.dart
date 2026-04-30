// model_business.dart

class ResGetBusinessAcivity {
  final bool success;
  final String message;
  final List<BusinessActivity> data;

  ResGetBusinessAcivity({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetBusinessAcivity.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<BusinessActivity> businessList = list.map((i) => BusinessActivity.fromJson(i)).toList();

    return ResGetBusinessAcivity(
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

class BusinessActivity {
  final int idBusinessActivity;
  final String businessActivity;

  BusinessActivity({
    required this.idBusinessActivity,
    required this.businessActivity,
  });

  factory BusinessActivity.fromJson(Map<String, dynamic> json) {
    return BusinessActivity(
      idBusinessActivity: json['id_business_activity'],
      businessActivity: json['business_activity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_business_activity': idBusinessActivity,
      'business_activity': businessActivity,
    };
  }
}
