class ResGetBanners {
  final String status;
  final String message;
  final List<BannerData> data;

  ResGetBanners({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ResGetBanners.fromJson(Map<String, dynamic> json) {
    return ResGetBanners(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: json['data'] != null
          ? List<BannerData>.from(
          json['data'].map((x) => BannerData.fromJson(x)))
          : [],
    );
  }
}

class BannerData {
  final int id;
  final String title;
  final String image;
  final String price;
  final int discount;
  final String startDate;
  final String endDate;
  final String status;
  final String imageUrl;

  BannerData({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.discount,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.imageUrl,
  });

  factory BannerData.fromJson(Map<String, dynamic> json) {
    return BannerData(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      price: json['price'] ?? '',
      discount: json['discount'] ?? 0,
      startDate: json['start_date'] ?? '',
      endDate: json['end_date'] ?? '',
      status: json['status'] ?? '',
      imageUrl: json['image_url'] ?? '',
    );
  }
}
