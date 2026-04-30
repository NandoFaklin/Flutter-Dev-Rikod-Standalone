class ResPostTransaction {
  final bool success;
  final TransactionData data;

  ResPostTransaction({
    required this.success,
    required this.data,
  });

  factory ResPostTransaction.fromJson(Map<String, dynamic> json) {
    return ResPostTransaction(
      success: json['success'] ?? false,
      data: TransactionData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'data': data.toJson(),
  };
}

class TransactionData {
  final int? idTransaction;
  final String? transactionCode;
  final String? idCustomer;
  final String? idUser;
  final String? transactionNote;
  final String? price;
  final String? discount;
  final double? totalPrice;
  final double? alreadyPaid;
  final double? remainingPayment;
  final String? latitude;
  final String? longitude;
  final String? transactionStatus;
  final String? paymentMethod;
  final String? imageSignature;
  final String? imageReport;
  final String? updatedAt;
  final String? createdAt;
  final String? companyTelp;
  final String? companyEmail;
  final String? customerName;
  final String? customerTelp;
  final String? customerImage;

  TransactionData({
    this.idTransaction,
    this.transactionCode,
    this.idCustomer,
    this.idUser,
    this.transactionNote,
    this.price,
    this.discount,
    this.totalPrice,
    this.alreadyPaid,
    this.remainingPayment,
    this.latitude,
    this.longitude,
    this.transactionStatus,
    this.paymentMethod,
    this.imageSignature,
    this.imageReport,
    this.updatedAt,
    this.createdAt,
    this.companyTelp,
    this.companyEmail,
    this.customerName,
    this.customerTelp,
    this.customerImage,
  });

  factory TransactionData.fromJson(Map<String, dynamic> json) {
    return TransactionData(
      idTransaction: json['id_transaction'] is String
          ? int.tryParse(json['id_transaction'])
          : json['id_transaction'],
      transactionCode: json['transaction_code'],
      idCustomer: json['id_customer']?.toString(),
      idUser: json['id_user']?.toString(),
      transactionNote: json['transaction_note'],
      price: json['price']?.toString(),
      discount: json['discount']?.toString(),
      totalPrice: (json['total_price'] is String)
          ? double.tryParse(json['total_price'])
          : (json['total_price']?.toDouble() ?? 0.0),
      alreadyPaid: (json['already_paid'] is String)
          ? double.tryParse(json['already_paid'])
          : (json['already_paid']?.toDouble() ?? 0.0),
      remainingPayment: (json['remaining_payment'] is String)
          ? double.tryParse(json['remaining_payment'])
          : (json['remaining_payment']?.toDouble() ?? 0.0),
      latitude: json['latitude']?.toString(),
      longitude: json['longitude']?.toString(),
      transactionStatus: json['transaction_status'],
      paymentMethod: json['payment_method'],
      imageSignature: json['image_signature'],
      imageReport: json['image_report'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      companyTelp: json['company_telp'],
      companyEmail: json['company_email'],
      customerName: json['customer_name'],
      customerTelp: json['customer_telp'],
      customerImage: json['customer_image'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id_transaction': idTransaction,
    'transaction_code': transactionCode,
    'id_customer': idCustomer,
    'id_user': idUser,
    'transaction_note': transactionNote,
    'price': price,
    'discount': discount,
    'total_price': totalPrice,
    'already_paid': alreadyPaid,
    'remaining_payment': remainingPayment,
    'latitude': latitude,
    'longitude': longitude,
    'transaction_status': transactionStatus,
    'payment_method': paymentMethod,
    'image_signature': imageSignature,
    'image_report': imageReport,
    'updated_at': updatedAt,
    'created_at': createdAt,
    'company_telp': companyTelp,
    'company_email': companyEmail,
    'customer_name': customerName,
    'customer_telp': customerTelp,
    'customer_image': customerImage,
  };
}
