import 'dart:io';
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../data/data_source/data_global.dart';
import '../../../data/model/mybazzar/res_get_detail_product.dart';
import '../../../data/provider/provider_mybazzar.dart';

class EditJualanPage extends StatefulWidget {
  final ProductData product; // ⬅ tambah ini
  const EditJualanPage({
    super.key,
    required this.product, // ⬅ wajib dikirim
  });

  @override
  State<EditJualanPage> createState() => _EditJualanPageState();
}

class _EditJualanPageState extends State<EditJualanPage> {
  List<XFile> images = [];
  final ImagePicker picker = ImagePicker();
  bool isActive = true;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  String? selectedCategoryId;

  @override
  void initState() {
    super.initState();

    // set data dari model
    nameController.text = widget.product.name;
    priceController.text = widget.product.price;
    discountController.text = widget.product.discount.toString();
    descriptionController.text = widget.product.description;
    isActive = widget.product.status == "ENABLE";

    selectedCategoryId = widget.product.idCategory;

    // panggil API category list
    Future.microtask(() async {
      final provider = context.read<ProviderMyBazzar>();
      await provider.getCategoryList(context);

      // setelah dapat kategori list, biarkan dia tetap pakai idCategory dari product
      setState(() {});
    });
  }


  Future<void> pickImageSource() async {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text("Pilih dari Gallery"),
                onTap: () async {
                  Navigator.pop(context);
                  final List<XFile>? selectedImages = await picker.pickMultiImage();
                  if (selectedImages != null) {
                    setState(() {
                      images = (images + selectedImages).take(5).toList();
                    });
                  }
                },
              ),
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text("Ambil dari Camera"),
                onTap: () async {
                  Navigator.pop(context);
                  final XFile? photo = await picker.pickImage(source: ImageSource.camera);
                  if (photo != null) {
                    setState(() {
                      images = (images + [photo]).take(5).toList();
                    });
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void submitProduct() async {
    if (images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Sila pilih sekurang-kurangnya satu gambar")),
      );
      return;
    }

    if (selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Sila pilih kategori produk")),
      );
      return;
    }

    final provider = context.read<ProviderMyBazzar>();
    await provider.updateProduct(
      context,
      idproduct: widget.product.id.toString(),
      idCategory: selectedCategoryId!,
      name: nameController.text,
      price: double.tryParse(priceController.text) ?? 0,
      discount: int.tryParse(discountController.text) ?? 0,
      description: descriptionController.text,
      status: isActive,
      images: images.map((xfile) => File(xfile.path)).toList(),
      primaryIndex: 0, // default image utama dari list pertama
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderMyBazzar>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bazzarsecondColor,
        title: Row(
          children: [
            Image.asset("assets/images/logo-mybazzar.png", height: 30),
            const SizedBox(width: 8),
             Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  provider.businessData?.data.first.nameBusiness ?? "",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  "${dataGlobal.userLocation?.district} , ${dataGlobal.userLocation?.province}",
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
            const Spacer(),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Judul + Status toggle

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Edit Jualan",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () => setState(() => isActive = !isActive),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Text(
                            isActive ? "AKTIF " : "NON AKTIF ",
                            style: TextStyle(
                                color: isActive ? Colors.green : Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 20),
                          ),
                          Icon(Icons.arrow_drop_down_circle,
                              color: isActive ? Colors.green : Colors.red, size: 26),
                        ],
                      ),
                      const Text(
                        'Jualan akan dipaparkan di Mybazar',
                        style: TextStyle(color: Colors.grey, fontSize: 11),
                      )
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 🔹 Upload Gambar
            GestureDetector(
              onTap: pickImageSource,
              child: Container(
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset('assets/images/Rectangle 4414.png', fit: BoxFit.fitWidth)
              ),
            ),

            const SizedBox(height: 8),

            // 🔹 Preview gambar kecil
            if (images.length == 1 || images.length > 1)
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: images.length,
                  itemBuilder: (_, i) {
                    return Stack(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(right: 8),
                          child: Image.file(
                            File(images[i].path),
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                images.removeAt(i);
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.close, size: 18, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),


            const SizedBox(height: 16),

            // 🔹 Dropdown kategori
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: bazzarColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<String>(
                value: selectedCategoryId,
                underline: const SizedBox(),
                isExpanded: true,
                items: provider.categoryList?.data.map((cat) {
                  return DropdownMenuItem(
                    value: cat.id.toString(),
                    child: Text(cat.name),
                  );
                }).toList() ?? [],
                onChanged: (value) {
                  setState(() => selectedCategoryId = value);
                },
              ),
            ),


            const SizedBox(height: 16),
            _buildTextField("Nama Jualan", controller: nameController),
            const SizedBox(height: 12),
            _buildTextField("Harga Jualan", controller: priceController),
            const SizedBox(height: 12),
            _buildTextField("Harga Promosi (Jika ada)", controller: discountController),
            const SizedBox(height: 12),
            _buildTextField("Maklumat Produk",
                controller: descriptionController, maxLines: 4),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: submitProduct,
                child: const Text("Simpan",
                    style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hint,
      {TextEditingController? controller, int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: bazzarColor, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: bazzarColor, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
    );
  }
}
