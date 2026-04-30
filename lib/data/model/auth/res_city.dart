// res_get_city.dart

class ResGetCity {
  final bool success;
  final String message;
  final List<City> data;

  ResGetCity({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetCity.fromJson(Map<String, dynamic> json) {
    return ResGetCity(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? List<City>.from(json['data'].map((x) => City.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class City {
  final int idCity;
  final String idState;
  final String city;
  final String? representation;
  final String? association;
  final String? description;
  final String? description2;
  final String? phoneNumber;
  final String latitude;
  final String longitude;
  final String isActive;
  final String createdAt;
  final String updatedAt;

  City({
    required this.idCity,
    required this.idState,
    required this.city,
    this.representation,
    this.association,
    this.description,
    this.description2,
    this.phoneNumber,
    required this.latitude,
    required this.longitude,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory City.fromJson(Map<String, dynamic> json) => City(
    idCity: json['id_city'] ?? 0,
    idState: json['id_state'] ?? '',
    city: json['city'] ?? '',
    representation: json['representation'],
    association: json['association'],
    description: json['description'],
    description2: json['description2'],
    phoneNumber: json['phone_number'],
    latitude: json['latitude'] ?? '0',
    longitude: json['longitude'] ?? '0',
    isActive: json['is_active'] ?? 'DISABLE',
    createdAt: json['created_at'] ?? '',
    updatedAt: json['updated_at'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id_city': idCity,
    'id_state': idState,
    'city': city,
    'representation': representation,
    'association': association,
    'description': description,
    'description2': description2,
    'phone_number': phoneNumber,
    'latitude': latitude,
    'longitude': longitude,
    'is_active': isActive,
    'created_at': createdAt,
    'updated_at': updatedAt,
  };
}
