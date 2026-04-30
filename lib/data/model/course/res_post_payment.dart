class ResPostPayment {
  final bool success;
  final String message;
  final PaymentData? data;

  ResPostPayment({
    required this.success,
    required this.message,
    this.data,
  });

  factory ResPostPayment.fromJson(Map<String, dynamic> json) {
    return ResPostPayment(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? PaymentData.fromJson(json['data']) : null,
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

class PaymentData {
  final String paymentUrl;
  final String billCode;
  final String amount;
  final String course;

  PaymentData({
    required this.paymentUrl,
    required this.billCode,
    required this.amount,
    required this.course,
  });

  factory PaymentData.fromJson(Map<String, dynamic> json) {
    return PaymentData(
      paymentUrl: json['payment_url'] ?? '',
      billCode: json['bill_code'] ?? '',
      amount: json['amount'] ?? '',
      course: json['course'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'payment_url': paymentUrl,
      'bill_code': billCode,
      'amount': amount,
      'course': course,
    };
  }
}
