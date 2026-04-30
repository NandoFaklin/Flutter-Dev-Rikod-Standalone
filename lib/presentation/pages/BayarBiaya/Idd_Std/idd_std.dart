import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/primary_button.dart';
import '../Prepaid Reload/detail_reload.dart';

class DetailIDDSTD extends StatelessWidget {
  const DetailIDDSTD({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Detail IDD/STD",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Produk
            ProductCard(
              image: 'assets/images/box.jpg',
              title: "REDtone Plus",
              description: "Description",
              price: "MYR 35.0",
            ),

            const SizedBox(height: 16),

            // Detail Harga
            PriceDetailSection(
              items: const [
                PriceItem(title: "Pulsa didapatkan", value: "MYR 35.0"),
                PriceItem(title: "Cukai", value: "MYR 0.0"),
                PriceItem(title: "Caj Tambahan", value: "MYR 0.0"),
              ],
            ),

            const Spacer(),

            // Tombol Beli
            PrimaryButton(
              label: "Beli Paket",
              onPressed: () => Nav.to(const DetailReload()),
            ),
          ],
        ),
      ),
    );
  }
}

/// -------------------- COMPONENTS --------------------

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final String price;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Image.asset(image, height: 80),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(description, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 6),
                  Text(
                    price,
                    style: TextStyle(
                        color: primaryColor, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PriceItem {
  final String title;
  final String value;
  const PriceItem({required this.title, required this.value});
}

class PriceDetailSection extends StatelessWidget {
  final List<PriceItem> items;

  const PriceDetailSection({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            ListTile(
              title: Text(items[i].title),
              trailing: Text(
                items[i].value,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            if (i < items.length - 1) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}


