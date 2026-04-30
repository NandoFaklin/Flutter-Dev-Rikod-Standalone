class ResPostUpdateProduct {
  final String? status;
  final String? message;
  final ProductData? data;

  ResPostUpdateProduct({
    this.status,
    this.message,
    this.data,
  });

  factory ResPostUpdateProduct.fromJson(Map<String, dynamic> json) {
    return ResPostUpdateProduct(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? ProductData.fromJson(json['data']) : null,
    );
  }
}

class ProductData {
  final int? id;
  final String? idOwner;
  final String? idCategory;
  final String? name;
  final String? description;
  final String? price;
  final int? discount;
  final String? status;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final List<ProductImage>? images;
  final Owner? owner;
  final Category? category;
  final List<dynamic>? activeVariants;

  ProductData({
    this.id,
    this.idOwner,
    this.idCategory,
    this.name,
    this.description,
    this.price,
    this.discount,
    this.status,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.images,
    this.owner,
    this.category,
    this.activeVariants,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) {
    return ProductData(
      id: json['id'],
      idOwner: json['id_owner'],
      idCategory: json['id_category'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      discount: json['discount'],
      status: json['status'],
      deletedAt: json['deleted_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      images: json['images'] != null
          ? List<ProductImage>.from(
          json['images'].map((x) => ProductImage.fromJson(x)))
          : [],
      owner: json['owner'] != null ? Owner.fromJson(json['owner']) : null,
      category:
      json['category'] != null ? Category.fromJson(json['category']) : null,
      activeVariants: json['active_variants'] ?? [],
    );
  }
}

class ProductImage {
  final int? id;
  final String? idProduct;
  final String? imagePath;
  final bool? isPrimary;
  final String? createdAt;
  final String? updatedAt;
  final String? imageUrl;

  ProductImage({
    this.id,
    this.idProduct,
    this.imagePath,
    this.isPrimary,
    this.createdAt,
    this.updatedAt,
    this.imageUrl,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      id: json['id'],
      idProduct: json['id_product'],
      imagePath: json['image_path'],
      isPrimary: json['is_primary'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      imageUrl: json['image_url'],
    );
  }
}

class Owner {
  final int? id;
  final String? idRole;
  final String? fullname;
  final String? email;
  final String? phoneNumber;
  final String? isActive;
  final String? emailVerifiedAt;
  final String? profile;
  final String? createdAt;
  final String? updatedAt;
  final String? profileUrl;

  Owner({
    this.id,
    this.idRole,
    this.fullname,
    this.email,
    this.phoneNumber,
    this.isActive,
    this.emailVerifiedAt,
    this.profile,
    this.createdAt,
    this.updatedAt,
    this.profileUrl,
  });

  factory Owner.fromJson(Map<String, dynamic> json) {
    return Owner(
      id: json['id'],
      idRole: json['id_role'],
      fullname: json['fullname'],
      email: json['email'],
      phoneNumber: json['phone_number'],
      isActive: json['is_active'],
      emailVerifiedAt: json['email_verified_at'],
      profile: json['profile'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      profileUrl: json['profile_url'],
    );
  }
}

class Category {
  final int? id;
  final String? idUser;
  final String? name;
  final String? description;
  final String? image;
  final String? status;
  final String? createdAt;
  final String? updatedAt;
  final String? imageUrl;

  Category({
    this.id,
    this.idUser,
    this.name,
    this.description,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.imageUrl,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      idUser: json['id_user'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      imageUrl: json['image_url'],
    );
  }
}
