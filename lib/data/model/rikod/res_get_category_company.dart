class ResGetCategoryCompany {
  final bool isSuccess;
  final String? newtoken;
  final bool emailVerified;
  final bool paymentPaid;
  final dynamic accessUser; // null di response ini
  final bool isFree;
  final bool accountExist;
  final String message;
  final List<CategoryCompany> data;
  final dynamic errors;

  ResGetCategoryCompany({
    required this.isSuccess,
    this.newtoken,
    required this.emailVerified,
    required this.paymentPaid,
    this.accessUser,
    required this.isFree,
    required this.accountExist,
    required this.message,
    required this.data,
    this.errors,
  });

  factory ResGetCategoryCompany.fromJson(Map<String, dynamic> json) {
    return ResGetCategoryCompany(
      isSuccess: json['isSuccess'],
      newtoken: json['newtoken'],
      emailVerified: json['emailVerified'],
      paymentPaid: json['paymentPaid'],
      accessUser: json['accessUser'],
      isFree: json['isFree'],
      accountExist: json['accountExist'],
      message: json['message'],
      data: (json['data'] as List)
          .map((e) => CategoryCompany.fromJson(e))
          .toList(),
      errors: json['errors'],
    );
  }
}

class CategoryCompany {
  final int id;
  final String category;
  final String image;
  final String? description;
  final String isActive;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;

  CategoryCompany({
    required this.id,
    required this.category,
    required this.image,
    this.description,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory CategoryCompany.fromJson(Map<String, dynamic> json) {
    return CategoryCompany(
      id: json['id'],
      category: json['category'],
      image: json['image'],
      description: json['description'],
      isActive: json['is_active'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
    );
  }
}

