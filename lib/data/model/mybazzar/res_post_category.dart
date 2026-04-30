class ResPostCategory {
  final String status;
  final String message;
  final CategoryData? data;

  ResPostCategory({
    required this.status,
    required this.message,
    this.data,
  });

  factory ResPostCategory.fromJson(Map<String, dynamic> json) {
    return ResPostCategory(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: json['data'] != null ? CategoryData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data?.toJson(),
  };
}

class CategoryData {
  final int id;
  final int idUser;
  final String name;
  final String description;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String? imageUrl;
  final User? user;

  CategoryData({
    required this.id,
    required this.idUser,
    required this.name,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.imageUrl,
    this.user,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) {
    return CategoryData(
      id: json['id'] ?? 0,
      idUser: json['id_user'] is int
          ? json['id_user']
          : int.tryParse(json['id_user'].toString()) ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      imageUrl: json['image_url'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'id_user': idUser,
    'name': name,
    'description': description,
    'status': status,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'image_url': imageUrl,
    'user': user?.toJson(),
  };
}

class User {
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

  User({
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

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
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


