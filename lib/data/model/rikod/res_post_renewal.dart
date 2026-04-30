class ResPostRikodRenewal {
  final bool success;
  final String message;
  final dynamic data; // bisa Map atau String

  ResPostRikodRenewal({
    required this.success,
    required this.message,
    this.data,
  });

  factory ResPostRikodRenewal.fromJson(Map<String, dynamic> json) {
    return ResPostRikodRenewal(
      // Dua kemungkinan: "success" atau "sucess"
      success: json['success'] ?? json['sucess'] ?? false,
      message: json['message'] ?? '',
      data: json['data'], // bisa STRING atau MAP → aman
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data,
    };
  }
}
