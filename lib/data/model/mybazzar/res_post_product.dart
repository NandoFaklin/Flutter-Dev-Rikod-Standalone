class ResPostCreateProduct {
  final String status;
  final String message;
  final ProductData? data;

  ResPostCreateProduct({
    required this.status,
    required this.message,
    this.data,
  });

  factory ResPostCreateProduct.fromJson(Map<String, dynamic> json) {
    return ResPostCreateProduct(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: json['data'] != null ? ProductData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data?.toJson(),
  };
}

class ProductData {
  final int id;
  final int? idOwner;
  final String? idCategory;
  final String name;
  final String description;
  final String price;
  final int discount;
  final String status;
  final String createdAt;
  final String updatedAt;
  final Owner? owner;
  final Category? category;
  final List<ProductImage>? images;

  ProductData({
    required this.id,
    this.idOwner,
    this.idCategory,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.owner,
    this.category,
    this.images,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) {
    return ProductData(
      id: json['id'] ?? 0,
      idOwner: json['id_owner'],
      idCategory: json['id_category'],
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? '0',
      discount: json['discount'] ?? 0,
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      owner: json['owner'] != null ? Owner.fromJson(json['owner']) : null,
      category: json['category'] != null ? Category.fromJson(json['category']) : null,
      images: (json['images'] as List?)
          ?.map((e) => ProductImage.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'id_owner': idOwner,
    'id_category': idCategory,
    'name': name,
    'description': description,
    'price': price,
    'discount': discount,
    'status': status,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'owner': owner?.toJson(),
    'category': category?.toJson(),
    'images': images?.map((e) => e.toJson()).toList(),
  };
}

class Owner {
  final int id;
  final String? idRole;
  final String fullname;
  final String email;
  final String phoneNumber;
  final String? isActive;
  final String? emailVerifiedAt;
  final String? profile;
  final String createdAt;
  final String updatedAt;
  final String? profileUrl;

  Owner({
    required this.id,
    this.idRole,
    required this.fullname,
    required this.email,
    required this.phoneNumber,
    this.isActive,
    this.emailVerifiedAt,
    this.profile,
    required this.createdAt,
    required this.updatedAt,
    this.profileUrl,
  });

  factory Owner.fromJson(Map<String, dynamic> json) {
    return Owner(
      id: json['id'] ?? 0,
      idRole: json['id_role'],
      fullname: json['fullname'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      isActive: json['is_active'],
      emailVerifiedAt: json['email_verified_at'],
      profile: json['profile'],
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      profileUrl: json['profile_url'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'id_role': idRole,
    'fullname': fullname,
    'email': email,
    'phone_number': phoneNumber,
    'is_active': isActive,
    'email_verified_at': emailVerifiedAt,
    'profile': profile,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'profile_url': profileUrl,
  };
}

class Category {
  final int id;
  final String? idUser;
  final String name;
  final String description;
  final String? image;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String? imageUrl;

  Category({
    required this.id,
    this.idUser,
    required this.name,
    required this.description,
    this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.imageUrl,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? 0,
      idUser: json['id_user'],
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      image: json['image'],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      imageUrl: json['image_url'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'id_user': idUser,
    'name': name,
    'description': description,
    'image': image,
    'status': status,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'image_url': imageUrl,
  };
}

class ProductImage {
  final int id;
  final String? idProduct;
  final String imagePath;
  final bool isPrimary;
  final String createdAt;
  final String updatedAt;
  final String? imageUrl;

  ProductImage({
    required this.id,
    this.idProduct,
    required this.imagePath,
    required this.isPrimary,
    required this.createdAt,
    required this.updatedAt,
    this.imageUrl,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      id: json['id'] ?? 0,
      idProduct: json['id_product'],
      imagePath: json['image_path'] ?? '',
      isPrimary: json['is_primary'] ?? false,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      imageUrl: json['image_url'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'id_product': idProduct,
    'image_path': imagePath,
    'is_primary': isPrimary,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'image_url': imageUrl,
  };
}




