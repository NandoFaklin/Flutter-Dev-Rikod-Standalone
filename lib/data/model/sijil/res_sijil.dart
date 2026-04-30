class ResGetNoSijil {
  final bool success;
  final String message;
  final SijilData? data;

  ResGetNoSijil({
    required this.success,
    required this.message,
    this.data,
  });

  factory ResGetNoSijil.fromJson(Map<String, dynamic> json) {
    return ResGetNoSijil(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? SijilData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "success": success,
      "message": message,
      "data": data?.toJson(),
    };
  }
}

class SijilData {
  final String idUser;
  final String sijilNo;

  SijilData({
    required this.idUser,
    required this.sijilNo,
  });

  factory SijilData.fromJson(Map<String, dynamic> json) {
    return SijilData(
      idUser: json['id_user'] ?? '',
      sijilNo: json['sijil_no'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id_user": idUser,
      "sijil_no": sijilNo,
    };
  }
}
