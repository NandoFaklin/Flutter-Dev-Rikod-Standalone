class ResGetDetailRenewal {
  final bool success;
  final String message;
  final RenewalDetailData data;

  ResGetDetailRenewal({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetDetailRenewal.fromJson(Map<String, dynamic> json) {
    return ResGetDetailRenewal(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: RenewalDetailData.fromJson(json['data'] ?? {}),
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

class RenewalDetailData {
  final RenewalUser user;
  final RenewalMembership membership;
  final RenewalPackage renewalPackage;
  final dynamic lastPayment;
  final bool renewalNeeded;

  RenewalDetailData({
    required this.user,
    required this.membership,
    required this.renewalPackage,
    this.lastPayment,
    required this.renewalNeeded,
  });

  factory RenewalDetailData.fromJson(Map<String, dynamic> json) {
    return RenewalDetailData(
      user: RenewalUser.fromJson(json['user'] ?? {}),
      membership: RenewalMembership.fromJson(json['membership'] ?? {}),
      renewalPackage: RenewalPackage.fromJson(json['package'] ?? {}),
      lastPayment: json['last_payment'],
      renewalNeeded: json['renewal_needed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'membership': membership.toJson(),
      'package': renewalPackage.toJson(),
      'last_payment': lastPayment,
      'renewal_needed': renewalNeeded,
    };
  }
}

class RenewalUser {
  final String idUser;
  final String fullname;
  final String subscribeStatus;

  RenewalUser({
    required this.idUser,
    required this.fullname,
    required this.subscribeStatus,
  });

  factory RenewalUser.fromJson(Map<String, dynamic> json) {
    return RenewalUser(
      idUser: json['id_user']?.toString() ?? '',
      fullname: json['fullname'] ?? '',
      subscribeStatus: json['subscribe_status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_user': idUser,
      'fullname': fullname,
      'subscribe_status': subscribeStatus,
    };
  }
}

class RenewalMembership {
  final String expiredDate;
  final int daysRemaining;
  final bool isExpired;

  RenewalMembership({
    required this.expiredDate,
    required this.daysRemaining,
    required this.isExpired,
  });

  factory RenewalMembership.fromJson(Map<String, dynamic> json) {
    return RenewalMembership(
      expiredDate: json['expired_date'] ?? '',
      daysRemaining: json['days_remaining'] ?? 0,
      isExpired: json['is_expired'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'expired_date': expiredDate,
      'days_remaining': daysRemaining,
      'is_expired': isExpired,
    };
  }
}

class RenewalPackage {
  final String name;
  final num price;
  final String currency;
  final int duration;
  final String? description;

  RenewalPackage({
    required this.name,
    required this.price,
    required this.currency,
    required this.duration,
    this.description,
  });

  factory RenewalPackage.fromJson(Map<String, dynamic> json) {
    return RenewalPackage(
      name: json['name'] ?? '',
      price: json['price'] ?? 0,
      currency: json['currency'] ?? '',
      duration: json['duration'] ?? 0,
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
      'currency': currency,
      'duration': duration,
      'description': description,
    };
  }
}
