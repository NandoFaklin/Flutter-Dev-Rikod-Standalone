// res_get_sub_activity.dart

class ResGetSubActivity {
  final bool success;
  final String message;
  final List<SubBusinessActivity> data;

  ResGetSubActivity({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetSubActivity.fromJson(Map<String, dynamic> json) {
    return ResGetSubActivity(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SubBusinessActivity.fromJson(e))
          .toList() ??
          [],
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

class SubBusinessActivity {
  final int idSubBusinessActivity;
  final String subBusinessActivity;

  SubBusinessActivity({
    required this.idSubBusinessActivity,
    required this.subBusinessActivity,
  });

  factory SubBusinessActivity.fromJson(Map<String, dynamic> json) {
    return SubBusinessActivity(
      idSubBusinessActivity: json['id_sub_business_activity'] ?? 0,
      subBusinessActivity: json['sub_business_activity'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_sub_business_activity': idSubBusinessActivity,
      'sub_business_activity': subBusinessActivity,
    };
  }
}
