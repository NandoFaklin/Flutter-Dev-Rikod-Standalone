class ResCheckEmail {
  final bool? success;
  final String? message;
  final CheckEmailData? data;

  ResCheckEmail({
    this.success,
    this.message,
    this.data,
  });

  factory ResCheckEmail.fromJson(Map<String, dynamic> json) {
    return ResCheckEmail(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? CheckEmailData.fromJson(json['data'])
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

class CheckEmailData {
  final String? message;
  final String? sentTo;
  final String? oldEmail;
  final UserCheckEmail? user;

  CheckEmailData({
    this.message,
    this.sentTo,
    this.oldEmail,
    this.user,
  });

  factory CheckEmailData.fromJson(Map<String, dynamic> json) {
    return CheckEmailData(
      message: json['message'] as String?,
      sentTo: json['sent_to'] as String?,
      oldEmail: json['old_email'] as String?,
      user: json['user'] != null
          ? UserCheckEmail.fromJson(json['user'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'sent_to': sentTo,
      'old_email': oldEmail,
      'user': user?.toJson(),
    };
  }
}

// ========================= USER =========================

class UserCheckEmail {
  final int? id;
  final String? fullname;
  final String? phoneNumber;

  UserCheckEmail({
    this.id,
    this.fullname,
    this.phoneNumber,
  });

  factory UserCheckEmail.fromJson(Map<String, dynamic> json) {
    return UserCheckEmail(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? ''),
      fullname: json['fullname'] as String?,
      phoneNumber: json['phone_number'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullname': fullname,
      'phone_number': phoneNumber,
    };
  }
}
