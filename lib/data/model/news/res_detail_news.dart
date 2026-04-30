class ResGetDetailNews {
  final bool success;
  final String message;
  final DetailNewsData? data;

  ResGetDetailNews({
    required this.success,
    required this.message,
    this.data,
  });

  factory ResGetDetailNews.fromJson(Map<String, dynamic> json) {
    return ResGetDetailNews(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? DetailNewsData.fromJson(json['data'])
          : null,
    );
  }
}

class DetailNewsData {
  final String slug;
  final String title;
  final String coverUrl;
  final String content;
  final String excerpt;
  final List<String> tags;
  final List<String> categories;
  final String status;
  final String createdAt;

  DetailNewsData({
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

  factory DetailNewsData.fromJson(Map<String, dynamic> json) {
    return DetailNewsData(
      slug: json['slug'] ?? '',
      title: json['title'] ?? '',
      coverUrl: json['cover_url'] ?? '',
      content: json['content'] ?? '',
      excerpt: json['excerpt'] ?? '',
      tags: (json['tags'] as List?)?.map((e) => e.toString()).toList() ?? [],
      categories:
      (json['categories'] as List?)?.map((e) => e.toString()).toList() ?? [],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
