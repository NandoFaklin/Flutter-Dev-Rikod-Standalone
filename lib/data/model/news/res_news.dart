class ResGetNews {
  final bool success;
  final String message;
  final List<News> data;

  ResGetNews({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResGetNews.fromJson(Map<String, dynamic> json) {
    return ResGetNews(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => News.fromJson(e))
          .toList() ??
          [],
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

class News {
  final String slug;
  final String title;
  final String coverUrl;
  final String content;
  final String excerpt;
  final List<String> tags;
  final List<String> categories;
  final String status;
  final String createdAt;

  News({
    required this.slug,
    required this.title,
    required this.coverUrl,
    required this.content,
    required this.excerpt,
    required this.tags,
    required this.categories,
    required this.status,
    required this.createdAt,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      slug: json['slug'] ?? '',
      title: json['title'] ?? '',
      coverUrl: json['cover_url'] ?? '',
      content: json['content'] ?? '',
      excerpt: json['excerpt'] ?? '',
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'title': title,
      'cover_url': coverUrl,
      'content': content,
      'excerpt': excerpt,
      'tags': tags,
      'categories': categories,
      'status': status,
      'created_at': createdAt,
    };
  }
}
