class ResGetResetPasswordIC {
  final bool? success;
  final String? message;
  final ResetPasswordICData? data;

  ResGetResetPasswordIC({
    this.success,
    this.message,
    this.data,
  });

  factory ResGetResetPasswordIC.fromJson(Map<String, dynamic> json) {
    return ResGetResetPasswordIC(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? ResetPasswordICData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

// ========================= DATA =========================

class ResetPasswordICData {
  final String? email;
  final bool? verifiedWithMybzar;
  final bool? verifiedWithRikod;

  ResetPasswordICData({
    this.email,
    this.verifiedWithMybzar,
    this.verifiedWithRikod,
  });

  factory ResetPasswordICData.fromJson(Map<String, dynamic> json) {
    return ResetPasswordICData(
      email: json['email'] as String?,
      verifiedWithMybzar: json['verified_with_mybzar'] as bool?,
      verifiedWithRikod: json['verified_with_rikod'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'verified_with_mybzar': verifiedWithMybzar,
      'verified_with_rikod': verifiedWithRikod,
    };
  }
}
