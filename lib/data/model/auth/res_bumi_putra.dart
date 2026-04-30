class ResGetBumiPutra {
  final bool? success;
  final String? message;
  final List<BumiPutra>? data;

  ResGetBumiPutra({
    this.success,
    this.message,
    this.data,
  });

  factory ResGetBumiPutra.fromJson(Map<String, dynamic> json) {
    return ResGetBumiPutra(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? List<BumiPutra>.from(
        json['data'].map((x) => BumiPutra.fromJson(x)),
      )
          : [],
    );
  }
}

class BumiPutra {
  final int? idStatusNative;
  final String? statusNative;

  BumiPutra({
    this.idStatusNative,
    this.statusNative,
  });

  factory BumiPutra.fromJson(Map<String, dynamic> json) {
    return BumiPutra(
      idStatusNative: json['id_status_native'],
      statusNative: json['status_native'],
    );
  }
}
