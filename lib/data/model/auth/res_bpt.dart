// Model untuk item BPT
class Bpt {
  final int id;
  final String fullname;

  Bpt({
    required this.id,
    required this.fullname,
  });

  factory Bpt.fromJson(Map<String, dynamic> json) {
    return Bpt(
      id: json['id'] ?? 0,
      fullname: json['fullname'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullname': fullname,
    };
  }
}

// Model utama ResGetBpt
class ResGetBpt {
  final bool success;
  final String message;
  final List<Bpt> data;

  ResGetBpt({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetBpt.fromJson(Map<String, dynamic> json) {
    return ResGetBpt(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => Bpt.fromJson(e))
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
