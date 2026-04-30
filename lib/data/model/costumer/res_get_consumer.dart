// res_get_customer.dart
class ResGetCustomer {
  final bool success;
  final List<CustomerData> data;
  final Pagination? pagination; // opsional, karena ada pagination

  ResGetCustomer({
    required this.success,
    required this.data,
    this.pagination,
  });

  factory ResGetCustomer.fromJson(Map<String, dynamic> json) {
    return ResGetCustomer(
      success: json['success'] == true,
      data: (json['data'] as List<dynamic>? ?? [])
          .map((item) => CustomerData.fromJson(item as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.map((e) => e.toJson()).toList(),
      'pagination': pagination?.toJson(),
    };
  }
}

class CustomerData {
  final int idCustomer;
  final int idCompany;
  final String customerName;
  final String customerTelp;
  final String customerEmail;
  final String customerAddress;
  final String customerImage;
  final String createdAt;
  final String updatedAt;

  CustomerData({
    required this.idCustomer,
    required this.idCompany,
    required this.customerName,
    required this.customerTelp,
    required this.customerEmail,
    required this.customerAddress,
    required this.customerImage,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CustomerData.fromJson(Map<String, dynamic> json) {
    return CustomerData(
      idCustomer: _parseInt(json['id_customer']),
      idCompany: _parseInt(json['id_company']), // parsing aman untuk string/int
      customerName: json['customer_name']?.toString() ?? '',
      customerTelp: json['customer_telp']?.toString() ?? '',
      customerEmail: json['customer_email']?.toString() ?? '',
      customerAddress: json['customer_address']?.toString() ?? '',
      customerImage: json['customer_image']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_customer': idCustomer,
      'id_company': idCompany,
      'customer_name': customerName,
      'customer_telp': customerTelp,
      'customer_email': customerEmail,
      'customer_address': customerAddress,
      'customer_image': customerImage,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}

class Pagination {
  final int currentPage;
  final int perPage;
  final int total;
  final int lastPage;
  final String? nextPageUrl;
  final String? prevPageUrl;

  Pagination({
    required this.currentPage,
    required this.perPage,
    required this.total,
    required this.lastPage,
    this.nextPageUrl,
    this.prevPageUrl,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: _parseInt(json['current_page']),
      perPage: _parseInt(json['per_page']),
      total: _parseInt(json['total']),
      lastPage: _parseInt(json['last_page']),
      nextPageUrl: json['next_page_url']?.toString(),
      prevPageUrl: json['prev_page_url']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'per_page': perPage,
      'total': total,
      'last_page': lastPage,
      'next_page_url': nextPageUrl,
      'prev_page_url': prevPageUrl,
    };
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}
