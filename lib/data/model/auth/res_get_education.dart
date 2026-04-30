class ResGetTarafPendidikan {
  final bool success;
  final String message;
  final List<TarafPendidikan> data;

  ResGetTarafPendidikan({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetTarafPendidikan.fromJson(Map<String, dynamic> json) {
    return ResGetTarafPendidikan(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? List<TarafPendidikan>.from(
          json['data'].map((x) => TarafPendidikan.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data.map((x) => x.toJson()).toList(),
  };
}

class TarafPendidikan {
  final int id;
  final String name;
  final String description;

  TarafPendidikan({
    required this.id,
    required this.name,
    required this.description,
  });

  factory TarafPendidikan.fromJson(Map<String, dynamic> json) {
    return TarafPendidikan(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
  };
}
