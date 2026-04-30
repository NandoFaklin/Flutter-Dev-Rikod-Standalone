class ResGetProduct {
  final List<Product> data;
  final int? recordsTotal;
  final int? recordsFiltered;
  final int? limit;
  final int? offset;
  final String? orderBy;
  final String? orderDir;

  ResGetProduct({
    required this.data,
    this.recordsTotal,
    this.recordsFiltered,
    this.limit,
    this.offset,
    this.orderBy,
    this.orderDir,
  });

  factory ResGetProduct.fromJson(Map<String, dynamic> json) {
    return ResGetProduct(
      data: json['data'] != null && json['data'] is List
          ? (json['data'] as List)
          .map((e) => Product.fromJson(e))
          .toList()
          : [],
      recordsTotal: json['recordsTotal'] ?? 0,
      recordsFiltered: json['recordsFiltered'] ?? 0,
      limit: json['limit'] ?? 0,
      offset: json['offset'] ?? 0,
      orderBy: json['orderBy']?.toString() ?? '',
      orderDir: json['order_dir']?.toString() ?? '',
    );
  }
}

class Product {
  final int idProduct;
  final String? idKategori;
  final String? idCompany;
  final String? productName;
  final String? productDesc;
  final String? productPrice;
  final String? productImage;
  final String? productStock;
  final String? productSold;
  final String? useStock;
  final String? productType;
  final String? isPromo;
  final String? diskonType;
  final String? calcPrice;
  final String? isActive;
  final String? createdAt;
  final String? updatedAt;
  final int? no;
  final String? productImageUrl;
  final String? kategoriName;
  final String? promoPrice;
  final Kategori? kategori;

  Product({
    required this.idProduct,
    this.idKategori,
    this.idCompany,
    this.productName,
    this.productDesc,
    this.productPrice,
    this.productImage,
    this.productStock,
    this.productSold,
    this.useStock,
    this.productType,
    this.isPromo,
    this.diskonType,
    this.calcPrice,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.no,
    this.productImageUrl,
    this.kategoriName,
    this.promoPrice,
    this.kategori,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      idProduct: json['id_product'] is int
          ? json['id_product']
          : int.tryParse("${json['id_product']}") ?? 0,
      idKategori: json['id_kategori']?.toString(),
      idCompany: json['id_company']?.toString(),
      productName: json['product_name']?.toString() ?? '',
      productDesc: json['product_desc']?.toString() ?? '',
      productPrice: json['product_price']?.toString() ?? '0',
      productImage: json['product_image']?.toString() ?? '',
      productStock: json['product_stock']?.toString() ?? '0',
      productSold: json['product_sold']?.toString() ?? '0', // ✅ aman
      useStock: json['use_stock']?.toString() ?? '0',
      productType: json['product_type']?.toString() ?? '',
      isPromo: json['is_promo']?.toString() ?? '0',
      diskonType: json['diskon_type']?.toString() ?? '',
      calcPrice: json['calc_price']?.toString() ?? '0',
      isActive: json['is_active']?.toString() ?? '1',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
      no: json['no'] is int ? json['no'] : int.tryParse('${json['no']}'),
      productImageUrl: json['product_image_url']?.toString() ?? '',
      kategoriName: json['kategori_name']?.toString() ?? '',
      promoPrice: json['promo_price']?.toString() ?? '0',
      kategori: json['kategori'] != null
          ? Kategori.fromJson(json['kategori'])
          : null,
    );
  }
}

class Kategori {
  final int idKategori;
  final String idCompany;
  final String kategoriName;
  final String kategoriImage;
  final String description;
  final String isActive;
  final String createdAt;
  final String updatedAt;

  Kategori({
    required this.idKategori,
    required this.idCompany,
    required this.kategoriName,
    required this.kategoriImage,
    required this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Kategori.fromJson(Map<String, dynamic> json) {
    return Kategori(
      idKategori: json['id_kategori'] is int
          ? json['id_kategori']
          : int.tryParse('${json['id_kategori']}') ?? 0,
      idCompany: json['id_company']?.toString() ?? '',
      kategoriName: json['kategori_name']?.toString() ?? '',
      kategoriImage: json['kategori_image']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      isActive: json['is_active']?.toString() ?? '1',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
    );
  }
}
