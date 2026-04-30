import 'dart:convert';

// Fungsi untuk konversi JSON ke model
ResGetListCourse resGetListCourseFromJson(String str) =>
    ResGetListCourse.fromJson(json.decode(str));

// Fungsi untuk konversi model ke JSON
String resGetListCourseToJson(ResGetListCourse data) =>
    json.encode(data.toJson());

class ResGetListCourse {
  final bool? success;
  final String? message;
  final List<Course>? data;

  ResGetListCourse({
    this.success,
    this.message,
    this.data,
  });

  factory ResGetListCourse.fromJson(Map<String, dynamic> json) =>
      ResGetListCourse(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Course>.from(json["data"].map((x) => Course.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Course {
  final int? id;
  final String? title;
  final String? date;
  final String? category;

  Course({
    this.id,
    this.title,
    this.date,
    this.category,
  });

  factory Course.fromJson(Map<String, dynamic> json) => Course(
    id: json["id"],
    title: json["title"],
    date: json["date"],
    category: json["category"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "date": date,
    "category": category,
  };
}
