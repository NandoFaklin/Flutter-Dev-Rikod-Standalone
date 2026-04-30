import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants/app_color.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final String price;
  final String total;
  final int count;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const ProductCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.price,
    required this.total,
    required this.count,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _ProductImage(imagePath: imagePath),
            const SizedBox(width: 12),
            Expanded(
              child: _ProductDetails(
                title: title,
                price: price,
                total: total,
                count: count,
                onAdd: onAdd,
                onRemove: onRemove,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 Bagian gambar produk
class _ProductImage extends StatelessWidget {
  final String imagePath;
  const _ProductImage({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 85,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.orange[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset('assets/images/3d_delivery_box_parcel.jpg'),),
    );
  }
}

/// 🔹 Bagian detail produk
class _ProductDetails extends StatelessWidget {
  final String title;
  final String price;
  final String total;
  final int count;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const _ProductDetails({
    required this.title,
    required this.price,
    required this.total,
    required this.count,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Row(
          children: [
            const Text("Harga : ", style: TextStyle(fontSize: 13)),
            Text(price,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: primaryColor)),
          ],
        ),
        const SizedBox(height: 8),
        const Text("Jumlah :",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(total,
                style: TextStyle(
                    color: primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600)),
            _Counter(
              count: count,
              onAdd: onAdd,
              onRemove: onRemove,
            ),
          ],
        ),
      ],
    );
  }
}

/// 🔹 Bagian counter
class _Counter extends StatelessWidget {
  final int count;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const _Counter({
    required this.count,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onRemove,
          icon: const Icon(CupertinoIcons.minus_square),
        ),
        Text("$count"),
        IconButton(
          onPressed: onAdd,
          icon: const Icon(CupertinoIcons.plus_app),
        ),
      ],
    );
  }
}
