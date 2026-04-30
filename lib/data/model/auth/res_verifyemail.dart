class ResVerifyAccount {
  final bool success;
  final String message;
  final VerifyData? data;

  ResVerifyAccount({
    required this.success,
    required this.message,
    this.data,
  });

  factory ResVerifyAccount.fromJson(Map<String, dynamic> json) {
    return ResVerifyAccount(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? VerifyData.fromJson(json['data']) : null,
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

class VerifyData {
  final int id;
  final String fullname;
  final String email;
  final String phoneNumber;
  final String? emailVerifiedAt;
  final String isVerified;

  VerifyData({
    required this.id,
    required this.fullname,
    required this.email,
    required this.phoneNumber,
    this.emailVerifiedAt,
    required this.isVerified,
  });

  factory VerifyData.fromJson(Map<String, dynamic> json) {
    return VerifyData(
      id: json['id'] ?? 0,
      fullname: json['fullname'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      emailVerifiedAt: json['email_verified_at'],
      isVerified: json['is_verified'] ?? '0',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullname': fullname,
      'email': email,
      'phone_number': phoneNumber,
      'email_verified_at': emailVerifiedAt,
      'is_verified': isVerified,
    };
  }
}
