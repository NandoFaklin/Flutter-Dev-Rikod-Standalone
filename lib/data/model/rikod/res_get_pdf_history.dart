// ✅ Helper Functions (Taruh di atas atau buat file utils terpisah)
String? toStringSafe(dynamic value) {
  if (value == null) return null;
  return value.toString();
}

int? toIntSafe(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is String) return int.tryParse(value);
  return null;
}

double? toDoubleSafe(dynamic value) {
  if (value == null) return null;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

// ✅ ResGetPdfHistory Model
class ResGetPdfHistory {
  bool? isSuccess;
  String? newtoken;
  bool? emailVerified;
  bool? paymentPaid;
  dynamic accessUser;
  bool? isFree;
  bool? accountExist;
  String? message;
  List<TransactionHistory>? data;
  dynamic errors;

  ResGetPdfHistory({
    this.isSuccess,
    this.newtoken,
    this.emailVerified,
    this.paymentPaid,
    this.accessUser,
    this.isFree,
    this.accountExist,
    this.message,
    this.data,
    this.errors,
  });

  factory ResGetPdfHistory.fromJson(Map<String, dynamic> json) {
    return ResGetPdfHistory(
      isSuccess: json['isSuccess'] as bool?,
      newtoken: toStringSafe(json['newtoken']),
      emailVerified: json['emailVerified'] as bool?,
      paymentPaid: json['paymentPaid'] as bool?,
      accessUser: json['accessUser'],
      isFree: json['isFree'] as bool?,
      accountExist: json['accountExist'] as bool?,
      message: toStringSafe(json['message']),
      data: json['data'] != null
          ? List<TransactionHistory>.from(
          (json['data'] as List).map((x) => TransactionHistory.fromJson(x)))
          : [],
      errors: json['errors'],
    );
  }
}

// ✅ TransactionHistory Model
class TransactionHistory {
  int? idTransaction;
  String? idUser;
  String? idCustomer;
  String? transactionCode;
  String? transactionNote;
  String? price;
  String? discount;
  String? totalPrice;
  String? alreadyPaid;
  String? remainingPayment;
  String? paymentMethod;
  String? transactionStatus;
  String? reasonVoid;
  String? latitude;
  String? longitude;
  String? imageSignature;
  String? imageReport;
  String? dateVoid;
  String? latestLinkPayment;
  String? createdAt;
  String? updatedAt;
  int? sumQty;
  int? countProduct;
  String? createdAtFormattedTimeOnly;
  String? createdAtFormattedDateOnly;
  Customer? customer;
  UserCompany? userCompany;

  TransactionHistory({
    this.idTransaction,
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
    this.sumQty,
    this.countProduct,
    this.createdAtFormattedTimeOnly,
    this.createdAtFormattedDateOnly,
    this.customer,
    this.userCompany,
  });

  factory TransactionHistory.fromJson(Map<String, dynamic> json) {
    return TransactionHistory(
      idTransaction: toIntSafe(json['id_transaction']),
      idUser: toStringSafe(json['id_user']),
      idCustomer: toStringSafe(json['id_customer']),
      transactionCode: toStringSafe(json['transaction_code']),
      transactionNote: toStringSafe(json['transaction_note']),
      price: toStringSafe(json['price']),
      discount: toStringSafe(json['discount']),
      totalPrice: toStringSafe(json['total_price']),
      alreadyPaid: toStringSafe(json['already_paid']),
      remainingPayment: toStringSafe(json['remaining_payment']),
      paymentMethod: toStringSafe(json['payment_method']),
      transactionStatus: toStringSafe(json['transaction_status']),
      reasonVoid: toStringSafe(json['reason_void']),
      latitude: toStringSafe(json['latitude']),
      longitude: toStringSafe(json['longitude']),
      imageSignature: toStringSafe(json['image_signature']),
      imageReport: toStringSafe(json['image_report']),
      dateVoid: toStringSafe(json['date_void']),
      latestLinkPayment: toStringSafe(json['latest_link_payment']),
      createdAt: toStringSafe(json['created_at']),
      updatedAt: toStringSafe(json['updated_at']),
      sumQty: toIntSafe(json['sum_qty']),
      countProduct: toIntSafe(json['count_product']),
      createdAtFormattedTimeOnly:
      toStringSafe(json['created_at_formatted_time_only']),
      createdAtFormattedDateOnly:
      toStringSafe(json['created_at_formatted_date_only']),
      customer: json['customer'] != null
          ? Customer.fromJson(json['customer'])
          : null,
      userCompany: json['user_company'] != null
          ? UserCompany.fromJson(json['user_company'])
          : null,
    );
  }
}

// ✅ Customer Model
class Customer {
  int? idCustomer;
  String? idCompany;
  String? customerName;
  String? customerTelp;
  String? customerEmail;
  String? customerAddress;
  String? customerImage;
  String? createdAt;
  String? updatedAt;

  Customer({
    this.idCustomer,
    this.idCompany,
    this.customerName,
    this.customerTelp,
    this.customerEmail,
    this.customerAddress,
    this.customerImage,
    this.createdAt,
    this.updatedAt,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      idCustomer: toIntSafe(json['id_customer']),
      idCompany: toStringSafe(json['id_company']),
      customerName: toStringSafe(json['customer_name']),
      customerTelp: toStringSafe(json['customer_telp']),
      customerEmail: toStringSafe(json['customer_email']),
      customerAddress: toStringSafe(json['customer_address']),
      customerImage: toStringSafe(json['customer_image']),
      createdAt: toStringSafe(json['created_at']),
      updatedAt: toStringSafe(json['updated_at']),
    );
  }
}

// ✅ UserCompany Model
class UserCompany {
  int? idUser;
  String? idPaketSubscription;
  String? idPaketSubscriptionTemp;
  String? userIcNumber;
  String? userCode;
  String? companyId;
  String? userName;
  String? userTelp;
  String? userEmail;
  String? userBirthdate;
  String? userGender;
  String? userAddress;
  String? userPhoto;
  String? cashInHand;
  String? userStatus;
  String? paidAt;
  String? userExpired;
  String? paymentStatus;
  String? isActive;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? reasonDelete;
  String? emailVerifiedAt;
  String? verificationCode;
  String? isDatappk;
  String? apiToken;
  String? firebaseToken;

  UserCompany({
    this.idUser,
    this.idPaketSubscription,
    this.idPaketSubscriptionTemp,
    this.userIcNumber,
    this.userCode,
    this.companyId,
    this.userName,
    this.userTelp,
    this.userEmail,
    this.userBirthdate,
    this.userGender,
    this.userAddress,
    this.userPhoto,
    this.cashInHand,
    this.userStatus,
    this.paidAt,
    this.userExpired,
    this.paymentStatus,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.reasonDelete,
    this.emailVerifiedAt,
    this.verificationCode,
    this.isDatappk,
    this.apiToken,
    this.firebaseToken,
  });

  factory UserCompany.fromJson(Map<String, dynamic> json) {
    return UserCompany(
      idUser: toIntSafe(json['id_user']),
      idPaketSubscription: toStringSafe(json['id_paket_subscription']),
      idPaketSubscriptionTemp:
      toStringSafe(json['id_paket_subscription_temp']),
      userIcNumber: toStringSafe(json['user_ic_number']),
      userCode: toStringSafe(json['user_code']),
      companyId: toStringSafe(json['company_id']),
      userName: toStringSafe(json['user_name']),
      userTelp: toStringSafe(json['user_telp']),
      userEmail: toStringSafe(json['user_email']),
      userBirthdate: toStringSafe(json['user_birthdate']),
      userGender: toStringSafe(json['user_gender']),
      userAddress: toStringSafe(json['user_address']),
      userPhoto: toStringSafe(json['user_photo']),
      cashInHand: toStringSafe(json['cash_in_hand']),
      userStatus: toStringSafe(json['user_status']),
      paidAt: toStringSafe(json['paid_at']),
      userExpired: toStringSafe(json['user_expired']),
      paymentStatus: toStringSafe(json['payment_status']),
      isActive: toStringSafe(json['is_active']),
      createdAt: toStringSafe(json['created_at']),
      updatedAt: toStringSafe(json['updated_at']),
      deletedAt: toStringSafe(json['deleted_at']),
      reasonDelete: toStringSafe(json['reason_delete']),
      emailVerifiedAt: toStringSafe(json['email_verified_at']),
      verificationCode: toStringSafe(json['verification_code']),
      isDatappk: toStringSafe(json['is_datappk']),
      apiToken: toStringSafe(json['api_token']),
      firebaseToken: toStringSafe(json['firebase_token']),
    );
  }
}
