import 'dart:convert';

// Fungsi untuk konversi JSON ke model
DetailCourseResponse detailCourseResponseFromJson(String str) =>
    DetailCourseResponse.fromJson(json.decode(str));

// Fungsi untuk konversi model ke JSON
String detailCourseResponseToJson(DetailCourseResponse data) =>
    json.encode(data.toJson());

class DetailCourseResponse {
  final bool? success;
  final String? message;
  final DetailCourse? data;

  DetailCourseResponse({
    this.success,
    this.message,
    this.data,
  });

  factory DetailCourseResponse.fromJson(Map<String, dynamic> json) =>
      DetailCourseResponse(
        success: json["success"],
        message: json["message"],
        data: json["data"] != null
            ? DetailCourse.fromJson(json["data"])
            : null,
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
  };
}

class DetailCourse {
  final int? id;
  final String? course;
  final String? description;
  final String? cover;
  final String? date;
  final String? startTime;
  final String? endTime;
  final String? price;
  final String? currentQuota;
  final String? category;

  DetailCourse({
    this.id,
    this.course,
    this.description,
    this.cover,
    this.date,
    this.startTime,
    this.endTime,
    this.price,
    this.currentQuota,
    this.category,
  });

  factory DetailCourse.fromJson(Map<String, dynamic> json) => DetailCourse(
    id: json["id"],
    course: json["course"],
    description: json["description"],
    cover: json["cover"],
    date: json["date"],
    startTime: json["start_time"],
    endTime: json["end_time"],
    price: json["price"],
    currentQuota: json["current_quota"],
    category: json["category"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "course": course,
    "description": description,
    "cover": cover,
    "date": date,
    "start_time": startTime,
    "end_time": endTime,
    "price": price,
    "current_quota": currentQuota,
    "category": category,
  };
}
