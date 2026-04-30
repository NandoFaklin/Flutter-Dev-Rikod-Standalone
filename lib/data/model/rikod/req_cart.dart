class CartItem {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  int count;
  double discount; // baru

  CartItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.count = 1,
    this.discount = 0.0, // default 0
  });
}
