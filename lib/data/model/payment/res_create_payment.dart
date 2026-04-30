class ResCreatePayment {
  final bool success;
  final String message;
  final PaymentData? data;

  ResCreatePayment({
    required this.success,
    required this.message,
    this.data,
  });

  factory ResCreatePayment.fromJson(Map<String, dynamic> json) {
    return ResCreatePayment(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? PaymentData.fromJson(json['data'])
          : null,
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

class PaymentData {
  final bool isUpgrade;
  final PackageInfo? oldPackage;
  final PackageInfo? newPackage;
  final PaymentInfo? payment;

  PaymentData({
    required this.isUpgrade,
    this.oldPackage,
    this.newPackage,
    this.payment,
  });

  factory PaymentData.fromJson(Map<String, dynamic> json) {
    return PaymentData(
      isUpgrade: json['is_upgrade'] ?? false,
      oldPackage: json['old_package'] != null
          ? PackageInfo.fromJson(json['old_package'])
          : null,
      newPackage: json['new_package'] != null
          ? PackageInfo.fromJson(json['new_package'])
          : null,
      payment: json['payment'] != null
          ? PaymentInfo.fromJson(json['payment'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "is_upgrade": isUpgrade,
      "old_package": oldPackage?.toJson(),
      "new_package": newPackage?.toJson(),
      "payment": payment?.toJson(),
    };
  }
}

class PackageInfo {
  final int? id;
  final String? name;

  PackageInfo({
    this.id,
    this.name,
  });

  factory PackageInfo.fromJson(Map<String, dynamic> json) {
    return PackageInfo(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
    };
  }
}

class PaymentInfo {
  final String? idBill;
  final String? paymentUrl;
  final String? amount;
  final DateTime? dueAt;

  PaymentInfo({
    this.idBill,
    this.paymentUrl,
    this.amount,
    this.dueAt,
  });

  factory PaymentInfo.fromJson(Map<String, dynamic> json) {
    return PaymentInfo(
      idBill: json['id_bill'],
      paymentUrl: json['payment_url'],
      amount: json['amount']?.toString(),
      dueAt: json['due_at'] != null
          ? DateTime.tryParse(json['due_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id_bill": idBill,
      "payment_url": paymentUrl,
      "amount": amount,
      "due_at": dueAt?.toIso8601String(),
    };
  }
}
