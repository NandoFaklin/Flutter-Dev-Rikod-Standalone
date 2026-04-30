class ResGetStudy {
  final bool success;
  final String message;
  final List<Study> data;

  ResGetStudy({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetStudy.fromJson(Map<String, dynamic> json) {
    return ResGetStudy(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? List<Study>.from(json['data'].map((x) => Study.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data.map((x) => x.toJson()).toList(),
  };
}

class Study {
  final int idStudy;
  final String study;
  final String description;
  final String isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Study({
    required this.idStudy,
    required this.study,
    required this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Study.fromJson(Map<String, dynamic> json) {
    return Study(
      idStudy: json['id_study'] ?? 0,
      study: json['study'] ?? '',
      description: json['description'] ?? '',
      isActive: json['is_active'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id_study': idStudy,
    'study': study,
    'description': description,
    'is_active': isActive,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };
}
