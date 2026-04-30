class ResUpdateTransaction {
  final bool? success;
  final UpdateTransactionData? data;

  ResUpdateTransaction({this.success, this.data});

  factory ResUpdateTransaction.fromJson(Map<String, dynamic> json) {
    return ResUpdateTransaction(
      success: json['success'] ?? false,
      data: json['data'] != null
          ? UpdateTransactionData.fromJson(json['data'])
          : null,
    );
  }
}

class UpdateTransactionData {
  final int idTransaction;
  final String? idUser;
  final String? idCustomer;
  final String? transactionCode;
  final String? transactionNote;
  final String? price;
  final String? discount;
  final String? totalPrice;
  final String? alreadyPaid;
  final String? remainingPayment;
  final String? paymentMethod;
  final String? transactionStatus;
  final String? reasonVoid;
  final String? latitude;
  final String? longitude;
  final String? imageSignature;
  final String? imageReport;
  final String? dateVoid;
  final String? latestLinkPayment;
  final String? createdAt;
  final String? updatedAt;
  final String? customerTelp;

  UpdateTransactionData({
    required this.idTransaction,
    this.idUser,
    this.idCustomer,
    this.transactionCode,
    this.transactionNote,
    this.price,
    this.discount,
    this.totalPrice,
    this.alreadyPaid,
    this.remainingPayment,
    this.paymentMethod,
    this.transactionStatus,
    this.reasonVoid,
    this.latitude,
    this.longitude,
    this.imageSignature,
    this.imageReport,
    this.dateVoid,
    this.latestLinkPayment,
    this.createdAt,
    this.updatedAt,
    this.customerTelp,
  });

  factory UpdateTransactionData.fromJson(Map<String, dynamic> json) {
    return UpdateTransactionData(
      idTransaction: json['id_transaction'] ?? 0,
      idUser: json['id_user']?.toString(),
      idCustomer: json['id_customer']?.toString(),
      transactionCode: json['transaction_code'],
      transactionNote: json['transaction_note'],
      price: json['price'],
      discount: json['discount'],
      totalPrice: json['total_price'],
      alreadyPaid: json['already_paid'],
      remainingPayment: json['remaining_payment'],
      paymentMethod: json['payment_method'],
      transactionStatus: json['transaction_status'],
      reasonVoid: json['reason_void'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      imageSignature: json['image_signature'],
      imageReport: json['image_report'],
      dateVoid: json['date_void'],
      latestLinkPayment: json['latest_link_payment'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      customerTelp: json['customer_telp'],
    );
  }
}
