import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/ubah_senarai.dart';
import '../../../../data/data_source/data_global.dart';
import '../../../../data/model/rikod/res_Get_Category.dart';
import '../../../../data/provider/provider_product_category.dart';
import 'edit_category.dart';

class DetailCategory extends StatefulWidget {
  final CategoryItem currentProduct;
  const DetailCategory({super.key, required this.currentProduct});

  @override
  State<DetailCategory> createState() => _DetailCategoryState();
}

class _DetailCategoryState extends State<DetailCategory> {
  late CategoryItem currentProduct;
  late String status;

  @override
  void initState() {
    super.initState();
    currentProduct = widget.currentProduct;
    status = currentProduct.isActive == "YES" ? "YES" : "NO";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Detail Produk", style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () => Nav.to(EditCategoryScreen(currentProduct: currentProduct)),
            child: const Text("Ubah", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// STATUS PRODUK
            const Text("Status Produk"),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: status,
              items: const [
                DropdownMenuItem(
                  value: "YES",
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green),
                      SizedBox(width: 8),
                      Text("Aktif"),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: "NO",
                  child: Row(
                    children: [
                      Icon(Icons.cancel, color: Colors.red),
                      SizedBox(width: 8),
                      Text("Nyah - Aktif"),
                    ],
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  status = value!;
                });
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),

            const SizedBox(height: 16),

            /// GAMBAR PRODUK
            Image.asset(
              "assets/images/logoapp.png", // Placeholder image
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 15),
            Text(
              currentProduct.kategoriName ?? "",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 5),
            Divider(),
            const SizedBox(height: 5),
            Text(
              currentProduct.description ?? "",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            /// TOMBOL SIMPAN
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () async {
                  final provider =
                  Provider.of<ProviderProductCategory>(context, listen: false);

                  await provider.updateCategory(
                    context,
                    idCategory: currentProduct?.idKategori ?? 0,
                    category: currentProduct.kategoriName ?? '',
                    description: currentProduct.description ?? '',
                    idUser: dataGlobal.loginData?.data?.user?.idUser ?? 0,
                    isActive: status,
                  );
                },
                child: const Text("SIMPAN", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
