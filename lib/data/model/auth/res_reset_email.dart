class ResGetResetPasswordEmail {
  final bool success;
  final String message;
  final ResetPasswordData data;

  ResGetResetPasswordEmail({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetResetPasswordEmail.fromJson(Map<String, dynamic> json) {
    return ResGetResetPasswordEmail(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: ResetPasswordData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.toJson(),
    };
  }
}

class ResetPasswordData {
  final String resetLink;

  ResetPasswordData({required this.resetLink});

  factory ResetPasswordData.fromJson(Map<String, dynamic> json) {
    return ResetPasswordData(
      resetLink: json['reset_link'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reset_link': resetLink,
    };
  }
}
