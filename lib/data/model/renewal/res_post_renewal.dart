class ResPostRenewal {
  final bool success;
  final String message;
  final PostRenewalData data;

  ResPostRenewal({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResPostRenewal.fromJson(Map<String, dynamic> json) {
    return ResPostRenewal(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: PostRenewalData.fromJson(json['data'] ?? {}),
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

class PostRenewalData {
  final int idLogPayment;
  final String paymentUrl;
  final String billCode;
  final String amount;
  final String dueAt;

  PostRenewalData({
    required this.idLogPayment,
    required this.paymentUrl,
    required this.billCode,
    required this.amount,
    required this.dueAt,
  });

  factory PostRenewalData.fromJson(Map<String, dynamic> json) {
    return PostRenewalData(
      idLogPayment: json['id_log_payment'] ?? 0,
      paymentUrl: json['payment_url'] ?? '',
      billCode: json['bill_code'] ?? '',
      amount: json['amount']?.toString() ?? '0',
      dueAt: json['due_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_log_payment': idLogPayment,
      'payment_url': paymentUrl,
      'bill_code': billCode,
      'amount': amount,
      'due_at': dueAt,
    };
  }
}
