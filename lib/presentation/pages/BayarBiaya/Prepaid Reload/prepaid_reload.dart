import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_color.dart';
import '../Idd_Std/idd_std.dart';
import 'detail_idd.dart';

class PrepaidReload extends StatelessWidget {
  final String type;
  const PrepaidReload({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(8, (index) => "Celcom Int Monthly Unl");
    final itemsidd = List.generate(8, (index) => "REDtone Plus");

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Nav.back();
          },
        ),
        title:  Text(
          'IDD/STD ',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Apa yang anda perlukan?",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),

          // List Produk
          Expanded(
            child: ListView.builder(
              itemCount: type == "Prepaid" ? items.length : itemsidd.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        "assets/images/box.jpg", // ganti dengan file assetmu
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      type == "Prepaid" ? items[index] : itemsidd [index],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Description"),
                        SizedBox(height: 4),
                        Text(
                          "MYR 35.0 ~ MYR 120.0",
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      _handleTap(context);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  void _handleTap(BuildContext context) {
    switch (type) {
      case "Prepaid":
        Nav.to(DetailIDD());
        break;
      case "IDD":
        Nav.to(DetailIDDSTD());
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Halaman untuk $type belum tersedia")),
        );
    }
  }
}


