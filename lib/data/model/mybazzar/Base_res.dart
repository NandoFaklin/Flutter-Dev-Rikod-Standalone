class BaseRes {
  final String status;
  final String message;
  final dynamic data; // bisa null atau tipe lain jika di masa depan berubah

  BaseRes({
    required this.status,
    required this.message,
    this.data,
  });

  factory BaseRes.fromJson(Map<String, dynamic> json) {
    return BaseRes(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: json['data'], // null pada kasus ini
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data,
  };
}
