class ResGetDun {
  final String id;
  final String idState;
  final String idParliament;
  final String code;
  final String dun;

  ResGetDun({
    required this.id,
    required this.idState,
    required this.idParliament,
    required this.code,
    required this.dun,
  });

  factory ResGetDun.fromJson(Map<String, dynamic> json) {
    return ResGetDun(
      id: json['id'].toString(),
      idState: json['id_state'].toString(),
      idParliament: json['id_parliament'].toString(),
      code: json['code'] ?? '',
      dun: json['dun'] ?? '',
    );
  }
}
