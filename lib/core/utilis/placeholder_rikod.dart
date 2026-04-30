import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/core/utilis/primary_button.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/add_category.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/senarai_dashboard.dart';
import 'package:flutter/material.dart';
import '../../presentation/pages/Rikod/SenaraiProduct/add_product.dart';

class PlaceholderRikod extends StatelessWidget {
  final String place;
  const PlaceholderRikod({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    // Tentukan teks berdasarkan place
    String itemName = "";
    switch (place) {
      case 'home':
        itemName = "produk & kategori";
        break;
      case 'product':
        itemName = "produk";
        break;
      case 'kategori':
        itemName = "kategori";
        break;
      default:
        itemName = "item";
    }

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/arcticons_simplefilemanager.png', width: 140),
          const SizedBox(height: 10),
          Text(
            'Anda belum menambahkan $itemName',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          Text(
            'Sila buat $itemName anda sekarang',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 10),
            child: PrimaryButton(
              label: 'Tambahkan',
              onPressed: () {
                if (place == 'home') {
                  Nav.toAll(SenaraiDashboard());
                } else if (place == 'product') {
                  Nav.to(AddProductScreen());
                } else if (place == 'kategori') {
                  Nav.to(AddCategoryScreen());
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
