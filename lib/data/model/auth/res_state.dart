// model_state.dart

class ResGetState {
  final bool success;
  final String message;
  final List<StateData> data;

  ResGetState({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetState.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<StateData> stateList = list.map((i) => StateData.fromJson(i)).toList();

    return ResGetState(
      success: json['success'],
      message: json['message'],
      data: stateList,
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

class StateData {
  final int idState;
  final String idCountry;
  final String? localCode;
  final String state;
  final String? abbreviation;
  final String description;
  final String isActive;
  final String createdAt;
  final String updatedAt;

  StateData({
    required this.idState,
    required this.idCountry,
    this.localCode,
    required this.state,
    this.abbreviation,
    required this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory StateData.fromJson(Map<String, dynamic> json) {
    return StateData(
      idState: json['id_state'],
      idCountry: json['id_country'],
      localCode: json['local_code'],
      state: json['state'],
      abbreviation: json['abbreviation'],
      description: json['description'],
      isActive: json['is_active'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_state': idState,
      'id_country': idCountry,
      'local_code': localCode,
      'state': state,
      'abbreviation': abbreviation,
      'description': description,
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
