class UserLocation {
  final double? latitude;
  final double? longitude;
  final String? province;
  final String? city;
  final String? district;

  UserLocation({
    this.latitude,
    this.longitude,
    this.province,
    this.city,
    this.district,
  });

  UserLocation copyWith({
    double? latitude,
    double? longitude,
    String? province,
    String? city,
    String? district,
  }) {
    return UserLocation(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      province: province ?? this.province,
      city: city ?? this.city,
      district: district ?? this.district,
    );
  }

  Map<String, dynamic> toJson() => {
    'latitude': latitude,
    'longitude': longitude,
    'province': province,
    'city': city,
    'district': district,
  };

  factory UserLocation.fromJson(Map<String, dynamic> json) => UserLocation(
    latitude: json['latitude'],
    longitude: json['longitude'],
    province: json['province'],
    city: json['city'],
    district: json['district'],
  );
}
