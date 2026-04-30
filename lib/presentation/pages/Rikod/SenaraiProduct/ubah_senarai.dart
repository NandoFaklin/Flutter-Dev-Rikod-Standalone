import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/provider/provider_product_category.dart';
import '../../../../data/model/rikod/res_get_list_product.dart';
import '../../../../data/data_source/data_global.dart';

class EditProductPage extends StatefulWidget {
  final Product currentProduct;
  const EditProductPage({super.key, required this.currentProduct});

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  late TextEditingController nameController;
  late TextEditingController descController;
  late TextEditingController priceController;

  String selectedStatus = "Nyah - Aktif";
  String selectedCategory = "Kategori 1";

  final List<String> statusList = ["Aktif", "Nyah - Aktif"];
  final List<String> categoryList = ["Kategori 1", "Kategori 2", "Kategori 3"];

  File? pickedImage;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.currentProduct.productName);
    descController = TextEditingController(text: widget.currentProduct.productDesc);
    priceController =
        TextEditingController(text: widget.currentProduct.productPrice.toString());
    selectedStatus = widget.currentProduct.isActive == "YES" ? "Aktif" : "Nyah - Aktif";
    selectedCategory = widget.currentProduct.kategoriName!;
  }

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => pickedImage = File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ubah Butiran Produk"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Upload Gambar
            // Row(
            //   children: [
            //     ClipRRect(
            //       borderRadius: BorderRadius.circular(8),
            //       child: pickedImage != null
            //           ? Image.file(
            //         pickedImage!,
            //         width: 80,
            //         height: 80,
            //         fit: BoxFit.cover,
            //       )
            //           : Image.asset(
            //         "assets/images/product1.jpg",
            //         width: 80,
            //         height: 80,
            //         fit: BoxFit.cover,
            //       ),
            //     ),
            //     const SizedBox(width: 12),
            //     ElevatedButton(
            //       onPressed: pickImage,
            //       style: ElevatedButton.styleFrom(
            //         backgroundColor: Colors.grey[200],
            //         foregroundColor: Colors.black,
            //       ),
            //       child: const Text("Pilih Fail"),
            //     )
            //   ],
            // ),
            // const SizedBox(height: 20),

            /// Nama Produk
            const Text("Nama Produk"),

            const SizedBox(height: 6),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 20),

            /// Status
            const Text("Status"),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: selectedStatus,
              items: statusList
                  .map((e) => DropdownMenuItem(
                value: e,
                child: Text(
                  e,
                  style: TextStyle(
                    color: e == "Nyah - Aktif" ? Colors.red : Colors.green,
                  ),
                ),
              ))
                  .toList(),
              onChanged: (val) => setState(() => selectedStatus = val!),
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            // const SizedBox(height: 20),

            /// Kategori
            // const Text("Kategori"),
            // const SizedBox(height: 6),
            // DropdownButtonFormField<String>(
            //   value: selectedCategory,
            //   items: categoryList
            //       .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            //       .toList(),
            //   onChanged: (val) => setState(() => selectedCategory = val!),
            //   decoration: InputDecoration(
            //     border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            //   ),
            // ),
            const SizedBox(height: 20),

            /// Keterangan Produk
            const Text("Keterangan Produk"),
            const SizedBox(height: 6),
            TextField(
              controller: descController,
              maxLines: 3,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 20),

            /// Harga
            const Text("Harga"),
            const SizedBox(height: 6),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 30),

            /// Tombol Simpan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final provider =
                  Provider.of<ProviderProductCategory>(context, listen: false);

                  await provider.updateProduct(
                    context,
                    idProduct: widget.currentProduct.idProduct.toString(),
                    idUser: dataGlobal.loginData?.data?.user?.companyId.toString() ??'',
                    idKategori: widget.currentProduct.idKategori.toString(),
                    productName: nameController.text,
                    productDesc: descController.text,
                    productPrice: double.tryParse(priceController.text) ?? 0,
                    productStock: widget.currentProduct.productStock.toString(),
                    isActive: selectedStatus == "Aktif" ? "YES" : "NO",
                    imageFile: pickedImage,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Simpan",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
