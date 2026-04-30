// model_religion.dart

class ResGetReligion {
  final bool success;
  final String message;
  final List<Religion> data;

  ResGetReligion({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetReligion.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<Religion> religionList = list.map((i) => Religion.fromJson(i)).toList();

    return ResGetReligion(
      success: json['success'],
      message: json['message'],
      data: religionList,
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

class Religion {
  final int idReligion;
  final String religion;

  Religion({
    required this.idReligion,
    required this.religion,
  });

  factory Religion.fromJson(Map<String, dynamic> json) {
    return Religion(
      idReligion: json['id_religion'],
      religion: json['religion'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_religion': idReligion,
      'religion': religion,
    };
  }
}
