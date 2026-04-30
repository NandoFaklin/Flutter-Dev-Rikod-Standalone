class ResGetParliament {
  final String id;
  final String idState;
  final String code;
  final String parliament;

  ResGetParliament({
    required this.id,
    required this.idState,
    required this.code,
    required this.parliament,
  });

  factory ResGetParliament.fromJson(Map<String, dynamic> json) {
    return ResGetParliament(
      id: json['id'].toString(),
      idState: json['id_state'].toString(),
      code: json['code'] ?? '',
      parliament: json['parliament'] ?? '',
    );
  }
}
