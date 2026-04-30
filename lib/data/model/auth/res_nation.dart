// model_nation.dart

class ResGetNation {
  final bool success;
  final String message;
  final List<Nation> data;

  ResGetNation({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetNation.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<Nation> nationList = list.map((i) => Nation.fromJson(i)).toList();

    return ResGetNation(
      success: json['success'],
      message: json['message'],
      data: nationList,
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

class Nation {
  final int idNation;
  final String nation;

  Nation({
    required this.idNation,
    required this.nation,
  });

  factory Nation.fromJson(Map<String, dynamic> json) {
    return Nation(
      idNation: json['id_nation'],
      nation: json['nation'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_nation': idNation,
      'nation': nation,
    };
  }
}
