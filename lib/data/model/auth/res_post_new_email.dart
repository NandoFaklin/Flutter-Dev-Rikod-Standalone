class ResPostSendNewEmail {
  final bool success;
  final String message;
  final DataResetEmail data;

  ResPostSendNewEmail({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResPostSendNewEmail.fromJson(Map<String, dynamic> json) {
    return ResPostSendNewEmail(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: DataResetEmail.fromJson(json['data'] ?? {}),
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

class DataResetEmail {
  final String resetLink;
  final String sentTo;
  final String oldEmail;

  DataResetEmail({
    required this.resetLink,
    required this.sentTo,
    required this.oldEmail,
  });

  factory DataResetEmail.fromJson(Map<String, dynamic> json) {
    return DataResetEmail(
      resetLink: json['reset_link'] ?? '',
      sentTo: json['sent_to'] ?? '',
      oldEmail: json['old_email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reset_link': resetLink,
      'sent_to': sentTo,
      'old_email': oldEmail,
    };
  }
}
