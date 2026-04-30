class ResGetDetailCategory {
  final String status;
  final String message;
  final CategoryDetail? data;

  ResGetDetailCategory({
    required this.status,
    required this.message,
    this.data,
  });

  factory ResGetDetailCategory.fromJson(Map<String, dynamic> json) {
    return ResGetDetailCategory(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: json['data'] != null ? CategoryDetail.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data?.toJson(),
  };
}
class CategoryDetail {
  final int id;
  final String? idUser;
  final String name;
  final String description;
  final String? image;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String? imageUrl;
  final UserDetail? user;

  CategoryDetail({
    required this.id,
    this.idUser,
    required this.name,
    required this.description,
    this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.imageUrl,
    this.user,
  });

  factory CategoryDetail.fromJson(Map<String, dynamic> json) {
    return CategoryDetail(
      id: json['id'] ?? 0,
      idUser: json['id_user'],
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      image: json['image'],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      imageUrl: json['image_url'],
      user: json['user'] != null ? UserDetail.fromJson(json['user']) : null,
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
    'user': user?.toJson(),
  };
}

class UserDetail {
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

  UserDetail({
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

  factory UserDetail.fromJson(Map<String, dynamic> json) {
    return UserDetail(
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

