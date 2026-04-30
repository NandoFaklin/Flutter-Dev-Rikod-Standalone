class ResGetKadUsahawan {
  final bool? success;
  final String? message;
  final KadUsahawanData? data;

  ResGetKadUsahawan({this.success, this.message, this.data});

  factory ResGetKadUsahawan.fromJson(Map<String, dynamic> json) {
    return ResGetKadUsahawan(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? KadUsahawanData.fromJson(json['data']) : null,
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

class KadUsahawanData {
  final String? kadDigital;
  final bool? paymentPending;
  final String? shareLink;
  final String? qrCode;
  final String? pictureOfBusiness;
  final String? businessImageUrl;
  final String? nameOfBusiness;
  final String? fullname;
  final String? businessPhone;
  final String? businessEmail;
  final String? businessAddress;
  final String? businessImage;
  final String? Background;

  KadUsahawanData({
    this.kadDigital,
    this.paymentPending,
    this.shareLink,
    this.qrCode,
    this.pictureOfBusiness,
    this.businessImageUrl,
    this.nameOfBusiness,
    this.fullname,
    this.businessPhone,
    this.businessEmail,
    this.businessAddress,
    this.businessImage,
    this.Background,
  });

  factory KadUsahawanData.fromJson(Map<String, dynamic> json) {
    return KadUsahawanData(
      kadDigital: json['kad_digital'] as String?,
      paymentPending: json['paymentPending'] as bool?,
      shareLink: json['share_link'] as String?,
      qrCode: json['qr_code'] as String?,
      pictureOfBusiness: json['picture_of_business'] as String?,
      businessImageUrl: json['business_image_url'] as String?,
      nameOfBusiness: json['name_of_business'] as String?,
      fullname: json['fullname'] as String?,
      businessPhone: json['business_phone'] as String?,
      businessEmail: json['business_email'] as String?,
      businessAddress: json['business_address'] as String?,
      businessImage: json['business_image_url'] as String?,
      Background: json['background_url'] as String?,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kad_digital': kadDigital,
      'paymentPending': paymentPending,
      'share_link': shareLink,
      'qr_code': qrCode,
      'picture_of_business': pictureOfBusiness,
      'business_image_url': businessImageUrl,
      'name_of_business': nameOfBusiness,
      'fullname': fullname,
      'business_phone': businessPhone,
      'business_email': businessEmail,
      'business_address': businessAddress,
      'business_image_url': businessImage,
      'background_url': Background,
    };
  }
}
