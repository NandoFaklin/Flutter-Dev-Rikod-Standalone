// Model untuk item status perkahwinan
class MaritalStatus {
  final int idMaritalStatus;
  final String maritalStatus;

  MaritalStatus({
    required this.idMaritalStatus,
    required this.maritalStatus,
  });

  factory MaritalStatus.fromJson(Map<String, dynamic> json) {
    return MaritalStatus(
      idMaritalStatus: json['id_marital_status'] ?? 0,
      maritalStatus: json['marital_status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_marital_status': idMaritalStatus,
      'marital_status': maritalStatus,
    };
  }
}

// Model utama ResGetStatus
class ResGetStatus {
  final bool success;
  final String message;
  final List<MaritalStatus> data;

  ResGetStatus({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetStatus.fromJson(Map<String, dynamic> json) {
    return ResGetStatus(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => MaritalStatus.fromJson(e))
          .toList(),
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
