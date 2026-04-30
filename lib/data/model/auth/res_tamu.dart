// Model untuk item Tamu Desa
class VillageGuest {
  final int id;
  final String villageGuests;

  VillageGuest({
    required this.id,
    required this.villageGuests,
  });

  factory VillageGuest.fromJson(Map<String, dynamic> json) {
    return VillageGuest(
      id: json['id'] ?? 0,
      villageGuests: json['village_guests'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'village_guests': villageGuests,
    };
  }
}

// Model utama ResGetTamuDesa
class ResGetTamuDesa {
  final bool success;
  final String message;
  final List<VillageGuest> data;

  ResGetTamuDesa({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetTamuDesa.fromJson(Map<String, dynamic> json) {
    return ResGetTamuDesa(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => VillageGuest.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}
