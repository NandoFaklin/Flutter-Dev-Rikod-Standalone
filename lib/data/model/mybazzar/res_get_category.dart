class GetCategory {
  final String status;
  final String message;
  final List<CategoryData> data;

  GetCategory({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetCategory.fromJson(Map<String, dynamic> json) {
    return GetCategory(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CategoryData.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data.map((e) => e.toJson()).toList(),
  };
}

class CategoryData {
  final int id;
  final String idUser;
  final String name;
  final String description;
  final String? image;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String? imageUrl;
  final User user;

  CategoryData({
    required this.id,
    required this.idUser,
    required this.name,
    required this.description,
    this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.imageUrl,
    required this.user,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) {
    return CategoryData(
      id: json['id'] ?? 0,
      idUser: json['id_user'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      image: json['image'],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      imageUrl: json['image_url'],
      user: User.fromJson(json['user'] ?? {}),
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
    'user': user.toJson(),
  };
}

class User {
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

  User({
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

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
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
