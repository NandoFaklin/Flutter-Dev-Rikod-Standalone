import 'dart:convert';

TermConditionResponse termConditionResponseFromJson(String str) =>
    TermConditionResponse.fromJson(json.decode(str));

String termConditionResponseToJson(TermConditionResponse data) =>
    json.encode(data.toJson());

class TermConditionResponse {
  final bool? success;
  final String? message;
  final List<TermCondition>? data;

  TermConditionResponse({
    this.success,
    this.message,
    this.data,
  });

  factory TermConditionResponse.fromJson(Map<String, dynamic> json) =>
      TermConditionResponse(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<TermCondition>.from(
            json["data"].map((x) => TermCondition.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class TermCondition {
  final int? idTermConditions;
  final String? idLevel;
  final String? termConditions;
  final String? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  TermCondition({
    this.idTermConditions,
    this.idLevel,
    this.termConditions,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory TermCondition.fromJson(Map<String, dynamic> json) => TermCondition(
    idTermConditions: json["id_term_conditions"],
    idLevel: json["id_level"],
    termConditions: json["term_conditions"],
    isActive: json["is_active"],
    createdAt: json["created_at"] != null
        ? DateTime.parse(json["created_at"])
        : null,
    updatedAt: json["updated_at"] != null
        ? DateTime.parse(json["updated_at"])
        : null,
  );

  Map<String, dynamic> toJson() => {
    "id_term_conditions": idTermConditions,
    "id_level": idLevel,
    "term_conditions": termConditions,
    "is_active": isActive,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
