import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/ubah_senarai.dart';

import '../../../../core/constants/app_color.dart';
import '../../../../data/model/rikod/res_get_list_product.dart';
import '../../../../data/provider/provider_product_category.dart';
import '../../../../data/data_source/data_global.dart';

class DetailSenarai extends StatefulWidget {
  final Product currentProduct;
  const DetailSenarai({super.key, required this.currentProduct});

  @override
  State<DetailSenarai> createState() => _DetailSenaraiState();
}

class _DetailSenaraiState extends State<DetailSenarai> {
  late Product currentProduct;
  late String status;

  @override
  void initState() {
    super.initState();
    currentProduct = widget.currentProduct;
    status = currentProduct.isActive == "YES" ? "Aktif" : "Nyah - Aktif";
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
            onPressed: () => Nav.to(EditProductPage(currentProduct: currentProduct)),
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
                  value: "Aktif",
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green),
                      SizedBox(width: 8),
                      Text("Aktif"),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: "Nyah - Aktif",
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

            /// KATEGORI
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage("assets/images/box.jpg"),
                  radius: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  currentProduct.kategoriName ?? "",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// GAMBAR PRODUK
            (currentProduct?.productImageUrl == null ||
                currentProduct.productImageUrl!.isEmpty)
                ? Image.asset(
              "assets/images/logoapp.png",
              width: double.infinity,
              fit: BoxFit.cover,
            )
                : Image.network(
              currentProduct.productImageUrl ?? "" ,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Image.asset(
                "assets/images/logoapp.png",
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 12),
            Text(
              "RM ${currentProduct.productPrice}",
              style: TextStyle(
                  color: primaryColor, fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              currentProduct.productName ?? "",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Text(
              currentProduct.productDesc ?? "",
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

                  // File placeholder, bisa diganti dengan ImagePicker
                  File dummyFile = File("assets/images/product1.jpg");

                  await provider.updateProduct(
                    context,
                    idProduct: currentProduct.idProduct.toString(),
                    idUser: dataGlobal.loginData?.data?.user?.companyId.toString() ??'',
                    idKategori: currentProduct.idKategori.toString(),
                    productName: currentProduct.productName ?? '',
                    productDesc: currentProduct.productDesc ?? '',
                    productPrice: double.tryParse(currentProduct.productPrice ?? '0') ?? 0,
                    productStock: currentProduct.productStock.toString(),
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
