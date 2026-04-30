class ResGetDetailProduct {
  final String status;
  final String message;
  final ProductData data;

  ResGetDetailProduct({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ResGetDetailProduct.fromJson(Map<String, dynamic> json) {
    return ResGetDetailProduct(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: ProductData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data.toJson(),
  };
}

class ProductData {
  final int id;
  final String idOwner;
  final String idCategory;
  final String name;
  final String description;
  final String price;
  final int discount;
  final String status;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  final PrimaryImage primaryImage;
  final List<ImageItem> childImages;
  final List<ImageItem> images;
  final Owner owner;
  final Category category;

  ProductData({
    required this.id,
    required this.idOwner,
    required this.idCategory,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
    required this.status,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.primaryImage,
    required this.childImages,
    required this.images,
    required this.owner,
    required this.category,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) {
    return ProductData(
      id: json['id'] ?? 0,
      idOwner: json['id_owner'] ?? '',
      idCategory: json['id_category'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? '',
      discount: json['discount'] ?? 0,
      status: json['status'] ?? '',
      deletedAt: json['deleted_at'],
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      primaryImage: PrimaryImage.fromJson(json['primary_image'] ?? {}),
      childImages: (json['child_images'] as List<dynamic>?)
          ?.map((e) => ImageItem.fromJson(e))
          .toList() ??
          [],
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => ImageItem.fromJson(e))
          .toList() ??
          [],
      owner: Owner.fromJson(json['owner'] ?? {}),
      category: Category.fromJson(json['category'] ?? {}),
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
    'deleted_at': deletedAt,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'primary_image': primaryImage.toJson(),
    'child_images': childImages.map((e) => e.toJson()).toList(),
    'images': images.map((e) => e.toJson()).toList(),
    'owner': owner.toJson(),
    'category': category.toJson(),
  };
}

class PrimaryImage {
  final int id;
  final String idProduct;
  final String imagePath;
  final bool isPrimary;
  final String createdAt;
  final String updatedAt;
  final String imageUrl;

  PrimaryImage({
    required this.id,
    required this.idProduct,
    required this.imagePath,
    required this.isPrimary,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
  });

  factory PrimaryImage.fromJson(Map<String, dynamic> json) => PrimaryImage(
    id: json['id'] ?? 0,
    idProduct: json['id_product'] ?? '',
    imagePath: json['image_path'] ?? '',
    isPrimary: json['is_primary'] ?? false,
    createdAt: json['created_at'] ?? '',
    updatedAt: json['updated_at'] ?? '',
    imageUrl: json['image_url'] ?? '',
  );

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

class ImageItem {
  final int id;
  final String idProduct;
  final String imagePath;
  final bool isPrimary;
  final String createdAt;
  final String updatedAt;
  final String imageUrl;

  ImageItem({
    required this.id,
    required this.idProduct,
    required this.imagePath,
    required this.isPrimary,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
  });

  factory ImageItem.fromJson(Map<String, dynamic> json) => ImageItem(
    id: json['id'] ?? 0,
    idProduct: json['id_product'] ?? '',
    imagePath: json['image_path'] ?? '',
    isPrimary: json['is_primary'] ?? false,
    createdAt: json['created_at'] ?? '',
    updatedAt: json['updated_at'] ?? '',
    imageUrl: json['image_url'] ?? '',
  );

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

class Owner {
  final int id;
  final String idRole;
  final String fullname;
  final String email;
  final String phoneNumber;
  final String isActive;
  final String? emailVerifiedAt;
  final String? profile;
  final String createdAt;
  final String updatedAt;
  final String? profileUrl;

  Owner({
    required this.id,
    required this.idRole,
    required this.fullname,
    required this.email,
    required this.phoneNumber,
    required this.isActive,
    this.emailVerifiedAt,
    this.profile,
    required this.createdAt,
    required this.updatedAt,
    this.profileUrl,
  });

  factory Owner.fromJson(Map<String, dynamic> json) => Owner(
    id: json['id'] ?? 0,
    idRole: json['id_role'] ?? '',
    fullname: json['fullname'] ?? '',
    email: json['email'] ?? '',
    phoneNumber: json['phone_number'] ?? '',
    isActive: json['is_active'] ?? '',
    emailVerifiedAt: json['email_verified_at'],
    profile: json['profile'],
    createdAt: json['created_at'] ?? '',
    updatedAt: json['updated_at'] ?? '',
    profileUrl: json['profile_url'],
  );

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
  final String idUser;
  final String name;
  final String description;
  final String? image;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String? imageUrl;

  Category({
    required this.id,
    required this.idUser,
    required this.name,
    required this.description,
    this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.imageUrl,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] ?? 0,
    idUser: json['id_user'] ?? '',
    name: json['name'] ?? '',
    description: json['description'] ?? '',
    image: json['image'],
    status: json['status'] ?? '',
    createdAt: json['created_at'] ?? '',
    updatedAt: json['updated_at'] ?? '',
    imageUrl: json['image_url'],
  );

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
