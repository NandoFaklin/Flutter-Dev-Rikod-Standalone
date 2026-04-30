class ResGetCategory {
  final bool success;
  final String message;
  final CategoryData? data;

  ResGetCategory({
    required this.success,
    required this.message,
    this.data,
  });

  factory ResGetCategory.fromJson(Map<String, dynamic> json) {
    return ResGetCategory(
      success: json['success'] == true,
      message: json['message']?.toString() ?? '',
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? CategoryData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data?.toJson(),
  };
}

class CategoryData {
  final int currentPage;
  final List<CategoryItem> data;
  final String? firstPageUrl;
  final int? from;
  final int? lastPage;
  final String? lastPageUrl;
  final List<Link> links;
  final String? nextPageUrl;
  final String? path;
  final int? perPage;
  final String? prevPageUrl;
  final int? to;
  final int? total;

  CategoryData({
    required this.currentPage,
    required this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    required this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) {
    List<CategoryItem> safeData = [];
    if (json['data'] != null && json['data'] is List) {
      safeData = (json['data'] as List)
          .map((e) => e is Map<String, dynamic>
          ? CategoryItem.fromJson(e)
          : null)
          .whereType<CategoryItem>()
          .toList();
    }

    List<Link> safeLinks = [];
    if (json['links'] != null && json['links'] is List) {
      safeLinks = (json['links'] as List)
          .map((e) => e is Map<String, dynamic> ? Link.fromJson(e) : null)
          .whereType<Link>()
          .toList();
    }

    return CategoryData(
      currentPage: int.tryParse(json['current_page']?.toString() ?? '') ?? 1,
      data: safeData,
      firstPageUrl: json['first_page_url']?.toString(),
      from: int.tryParse(json['from']?.toString() ?? ''),
      lastPage: int.tryParse(json['last_page']?.toString() ?? ''),
      lastPageUrl: json['last_page_url']?.toString(),
      links: safeLinks,
      nextPageUrl: json['next_page_url']?.toString(),
      path: json['path']?.toString(),
      perPage: int.tryParse(json['per_page']?.toString() ?? ''),
      prevPageUrl: json['prev_page_url']?.toString(),
      to: int.tryParse(json['to']?.toString() ?? ''),
      total: int.tryParse(json['total']?.toString() ?? ''),
    );
  }

  Map<String, dynamic> toJson() => {
    'current_page': currentPage,
    'data': data.map((e) => e.toJson()).toList(),
    'first_page_url': firstPageUrl,
    'from': from,
    'last_page': lastPage,
    'last_page_url': lastPageUrl,
    'links': links.map((e) => e.toJson()).toList(),
    'next_page_url': nextPageUrl,
    'path': path,
    'per_page': perPage,
    'prev_page_url': prevPageUrl,
    'to': to,
    'total': total,
  };
}

class CategoryItem {
  final int idKategori;
  final String idCompany;
  final String kategoriName;
  final String kategoriImage;
  final String description;
  final String isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  CategoryItem({
    required this.idKategori,
    required this.idCompany,
    required this.kategoriName,
    required this.kategoriImage,
    required this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CategoryItem.fromJson(Map<String, dynamic> json) {
    DateTime tryParseDate(String? str) {
      if (str == null) return DateTime.now();
      try {
        return DateTime.parse(str);
      } catch (_) {
        return DateTime.now();
      }
    }

    return CategoryItem(
      idKategori: int.tryParse(json['id_kategori']?.toString() ?? '') ?? 0,
      idCompany: json['id_company']?.toString() ?? '',
      kategoriName: json['kategori_name']?.toString() ?? '',
      kategoriImage: json['kategori_image']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      isActive: json['is_active']?.toString() ?? 'NO',
      createdAt: tryParseDate(json['created_at']),
      updatedAt: tryParseDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id_kategori': idKategori,
    'id_company': idCompany,
    'kategori_name': kategoriName,
    'kategori_image': kategoriImage,
    'description': description,
    'is_active': isActive,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };
}

class Link {
  final String? url;
  final String label;
  final bool active;

  Link({this.url, required this.label, required this.active});

  factory Link.fromJson(Map<String, dynamic> json) {
    return Link(
      url: json['url']?.toString(),
      label: json['label']?.toString() ?? '',
      active: json['active'] == true,
    );
  }

  Map<String, dynamic> toJson() => {
    'url': url,
    'label': label,
    'active': active,
  };
}
