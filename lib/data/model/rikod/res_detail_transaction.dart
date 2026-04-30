import 'package:rikod_dev/data/model/rikod/res_get_list_product.dart';
import 'package:rikod_dev/data/model/rikod/res_get_pdf_history.dart';

class ResDetailTransaction {
  final bool? isSuccess;
  final String? message;
  final bool? emailVerified;
  final bool? paymentPaid;
  final bool? isFree;
  final bool? accountExist;
  final List<TransactionData> data;

  ResDetailTransaction({
    this.isSuccess,
    this.message,
    this.emailVerified,
    this.paymentPaid,
    this.isFree,
    this.accountExist,
    required this.data,
  });

  factory ResDetailTransaction.fromJson(Map<String, dynamic> json) {
    return ResDetailTransaction(
      isSuccess: json['isSuccess'] ?? false,
      message: json['message'],
      emailVerified: json['emailVerified'] ?? false,
      paymentPaid: json['paymentPaid'] ?? false,
      isFree: json['isFree'] ?? false,
      accountExist: json['accountExist'] ?? false,
      data: json['data'] != null
          ? List<TransactionData>.from(
          json['data'].map((x) => TransactionData.fromJson(x)))
          : [],
    );
  }
}

class TransactionData {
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
  final String? createdAt;
  final String? updatedAt;
  final String? createdTime;
  final String? createdDate;

  final List<DetailPayment> detailPayment;
  final List<DetailTransaksi> detailTransaksi;
  final List<ProdukTambahan> produkTambahan;
  final UserCompany? userCompany;
  final Customer? customer;

  TransactionData({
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
    this.createdAt,
    this.updatedAt,
    this.createdTime,
    this.createdDate,
    required this.detailPayment,
    required this.detailTransaksi,
    required this.produkTambahan,
    this.userCompany,
    this.customer,
  });

  factory TransactionData.fromJson(Map<String, dynamic> json) {
    return TransactionData(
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
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      createdTime: json['created_at_formatted_time_only'],
      createdDate: json['created_at_formatted_date_only'],
      detailPayment: json['detail_payment'] != null
          ? List<DetailPayment>.from(
          json['detail_payment'].map((x) => DetailPayment.fromJson(x)))
          : [],
      detailTransaksi: json['detail_transaksi'] != null
          ? List<DetailTransaksi>.from(
          json['detail_transaksi'].map((x) => DetailTransaksi.fromJson(x)))
          : [],
      produkTambahan: json['produk_tambahan'] != null
          ? List<ProdukTambahan>.from(
          json['produk_tambahan'].map((x) => ProdukTambahan.fromJson(x)))
          : [],
      userCompany: json['user_company'] != null
          ? UserCompany.fromJson(json['user_company'])
          : null,
      customer: json['customer'] != null
          ? Customer.fromJson(json['customer'])
          : null,
    );
  }

}

class DetailPayment {
  final int id;
  final String? idTransaction;
  final String? idUser;
  final String? idCustomer;
  final String? paymentAmount;
  final String? paymentDate;
  final String? paymentImage;
  final String? paymentSign;
  final String? paymentMethod;
  final String? currentPaid;
  final String? afterPaid;
  final String? approvedBy;
  final String? approvedAt;
  final String? statusApproval;
  final String? note;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;

  DetailPayment({
    required this.id,
    this.idTransaction,
    this.idUser,
    this.idCustomer,
    this.paymentAmount,
    this.paymentDate,
    this.paymentImage,
    this.paymentSign,
    this.paymentMethod,
    this.currentPaid,
    this.afterPaid,
    this.approvedBy,
    this.approvedAt,
    this.statusApproval,
    this.note,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory DetailPayment.fromJson(Map<String, dynamic> json) {
    return DetailPayment(
      id: json['id'] ?? 0,
      idTransaction: json['id_transaction']?.toString(),
      idUser: json['id_user']?.toString(),
      idCustomer: json['id_customer']?.toString(),
      paymentAmount: json['payment_amount']?.toString(),
      paymentDate: json['payment_date'],
      paymentImage: json['payment_image'],
      paymentSign: json['payment_sign'],
      paymentMethod: json['payment_method'],
      currentPaid: json['current_paid']?.toString(),
      afterPaid: json['after_paid']?.toString(),
      approvedBy: json['approved_by']?.toString(),
      approvedAt: json['approved_at'],
      statusApproval: json['status_approval'],
      note: json['note'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
    );
  }
}

class DetailTransaksi {
  final int idDetailTransaction;
  final String? idTransaction;
  final String? idProduct;
  final String? qty;
  final String? totalItemPrice;
  final String? createdAt;
  final String? updatedAt;
  final Product? product;

  DetailTransaksi({
    required this.idDetailTransaction,
    this.idTransaction,
    this.idProduct,
    this.qty,
    this.totalItemPrice,
    this.createdAt,
    this.updatedAt,
    this.product,
  });

  factory DetailTransaksi.fromJson(Map<String, dynamic> json) {
    return DetailTransaksi(
      idDetailTransaction: json['id_detail_transaction'] ?? 0,
      idTransaction: json['id_transaction']?.toString(),
      idProduct: json['id_product']?.toString(),
      qty: json['qty']?.toString(),
      totalItemPrice: json['total_item_price']?.toString(),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
    );
  }
}

class ProdukTambahan {
  final int idProductTambahan;
  final String? idTransaction;
  final String? productName;
  final String? productQty;
  final String? productPrice;
  final String? totalPrice;
  final String? createdAt;
  final String? updatedAt;

  ProdukTambahan({
    required this.idProductTambahan,
    this.idTransaction,
    this.productName,
    this.productQty,
    this.productPrice,
    this.totalPrice,
    this.createdAt,
    this.updatedAt,
  });

  factory ProdukTambahan.fromJson(Map<String, dynamic> json) {
    return ProdukTambahan(
      idProductTambahan: json['id_product_tambahan'] ?? 0,
      idTransaction: json['id_transaction']?.toString(),
      productName: json['product_name'],
      productQty: json['product_qty']?.toString(),
      productPrice: json['product_price']?.toString(),
      totalPrice: json['total_price']?.toString(),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

