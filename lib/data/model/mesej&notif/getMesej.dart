import 'dart:convert';

GetResMesej getResMesejFromJson(String str) => GetResMesej.fromJson(json.decode(str));

String getResMesejToJson(GetResMesej data) => json.encode(data.toJson());

class GetResMesej {
  final bool success;
  final String message;
  final List<MesejData> data;

  GetResMesej({
    required this.success,
    required this.message,
    required this.data,
  });

  factory GetResMesej.fromJson(Map<String, dynamic> json) => GetResMesej(
    success: json["success"],
    message: json["message"],
    data: List<MesejData>.from(json["data"].map((x) => MesejData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class MesejData {
  final int id;
  final dynamic idUser;
  final String title;
  final String body;
  final String isRead;
  final String type;
  final String media;
  final DateTime createdAt;
  final DateTime updatedAt;

  MesejData({
    required this.id,
    required this.idUser,
    required this.title,
    required this.body,
    required this.isRead,
    required this.type,
    required this.media,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MesejData.fromJson(Map<String, dynamic> json) => MesejData(
    id: json["id"],
    idUser: json["id_user"],
    title: json["title"],
    body: json["body"],
    isRead: json["is_read"],
    type: json["type"],
    media: json["media"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "id_user": idUser,
    "title": title,
    "body": body,
    "is_read": isRead,
    "type": type,
    "media": media,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}
