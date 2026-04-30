// model_gender.dart

class ResGetGender {
  final bool success;
  final String message;
  final List<Gender> data;

  ResGetGender({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetGender.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<Gender> genderList = list.map((i) => Gender.fromJson(i)).toList();

    return ResGetGender(
      success: json['success'],
      message: json['message'],
      data: genderList,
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

class Gender {
  final int idGender;
  final String gender;

  Gender({
    required this.idGender,
    required this.gender,
  });

  factory Gender.fromJson(Map<String, dynamic> json) {
    return Gender(
      idGender: json['id_gender'],
      gender: json['gender'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_gender': idGender,
      'gender': gender,
    };
  }
}
