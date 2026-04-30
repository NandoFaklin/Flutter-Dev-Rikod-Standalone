class ResCheckRenewal {
  final bool success;
  final String message;
  final RenewalData data;

  ResCheckRenewal({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResCheckRenewal.fromJson(Map<String, dynamic> json) {
    return ResCheckRenewal(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: RenewalData.fromJson(json['data'] ?? {}),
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

class RenewalData {
  final String subscribeStatus;
  final bool isExpired;
  final String expiredDate;
  final int daysRemaining;
  final bool needsRenewal;

  RenewalData({
    required this.subscribeStatus,
    required this.isExpired,
    required this.expiredDate,
    required this.daysRemaining,
    required this.needsRenewal,
  });

  factory RenewalData.fromJson(Map<String, dynamic> json) {
    return RenewalData(
      subscribeStatus: json['subscribe_status'] ?? '',
      isExpired: json['is_expired'] ?? false,
      expiredDate: json['expired_date'] ?? '',
      daysRemaining: json['days_remaining'] ?? 0,
      needsRenewal: json['needs_renewal'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subscribe_status': subscribeStatus,
      'is_expired': isExpired,
      'expired_date': expiredDate,
      'days_remaining': daysRemaining,
      'needs_renewal': needsRenewal,
    };
  }
}
