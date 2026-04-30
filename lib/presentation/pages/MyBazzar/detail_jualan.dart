import 'dart:io';
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../data/provider/provider_product_category.dart';
import '../../../data/provider/provider_mybazzar.dart';
import 'edit_jualan.dart';

class DetailJualan extends StatefulWidget {
  final int productId;
  const DetailJualan({super.key, required this.productId});

  @override
  State<DetailJualan> createState() => _DetailJualanState();
}

class _DetailJualanState extends State<DetailJualan> {
  late String status;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = context.read<ProviderMyBazzar>();
      provider.getProductDetail(context, widget.productId);
      final product = provider.productDetail?.data;
      setState(() {
        status = product?.status == "ENABLE" ? "Aktif" : "Nyah - Aktif";
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderMyBazzar>();
    final product = provider.productDetail?.data;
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
            onPressed: () {
              Nav.to(EditJualanPage(product: product!));
            },
            child: const Text("Ubah", style: TextStyle(color: Colors.white)),
          ),
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    title: const Text(
                      "Padam Produk",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    content: const Text(
                      "Adakah anda pasti mahu memadam produk ini? Tindakan ini tidak boleh dipulihkan.",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Batal",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          provider.deleteProduct(
                            context,
                            idProduct: product?.id.toString() ?? '',
                          );
                        },
                        child: const Text(
                          "Ya, Padam",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
            icon: const Icon(Icons.delete, color: Colors.white),
          ),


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
                  product?.category.name ?? "",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// GAMBAR PRODUK
          (product?.primaryImage.imageUrl == null ||
              product!.primaryImage.imageUrl.isEmpty)
              ? Image.asset(
            "assets/images/logo-pink.png",
            width: double.infinity,
            fit: BoxFit.cover,
          )
              : Image.network(
            product!.primaryImage.imageUrl,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Image.asset(
              "assets/images/logo-pink.png",
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),


          const SizedBox(height: 12),
            Text(
              "RM ${product?.price ?? "-"}",
              style:  TextStyle(
                  color: primaryColor, fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              product?.name ?? "",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Text(
              product?.description ?? "",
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
                  final provider = context.read<ProviderMyBazzar>();

                  // Konversi dropdown ke backend format
                  final bool statusValue = status == "Aktif";
                  await provider.updateProduct(
                    context,
                    idproduct: product!.id.toString(),
                    status: statusValue, // hanya update status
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
