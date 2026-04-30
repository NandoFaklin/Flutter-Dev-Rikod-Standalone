import 'dart:io';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/core/utilis/primary_button.dart';
import 'package:rikod_dev/data/provider/provider_product_category.dart';

import '../../../../data/model/rikod/res_Get_Category.dart';

class EditCategoryScreen extends StatefulWidget {
  final CategoryItem currentProduct;
  const EditCategoryScreen({super.key,required this.currentProduct});

  @override
  State<EditCategoryScreen> createState() => _EditCategoryScreenState();
}

class _EditCategoryScreenState extends State<EditCategoryScreen> {
  late String status;
  // --- STATE MANAGEMENT ---
  final _formKey = GlobalKey<FormState>();


  File? _selectedImage;
  String _selectedStatus = 'Aktif';
  final List<String> _statusOptions = ['Aktif', 'Tidak Aktif'];

  late TextEditingController nameController;
  late TextEditingController descController;


  String selectedStatus = "Nyah - Aktif";
  String selectedCategory = "Kategori 1";

  final List<String> statusList = ["Aktif", "Nyah - Aktif"];
  final List<String> categoryList = ["Kategori 1", "Kategori 2", "Kategori 3"];

  File? pickedImage;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.currentProduct.kategoriName);
    descController = TextEditingController(text: widget.currentProduct.description);
    selectedStatus = widget.currentProduct.isActive == "YES" ? "Aktif" : "Nyah - Aktif";
    selectedCategory = widget.currentProduct.kategoriName!;
  }


  // --- IMAGE PICKER ---
  Future<void> _pickImage() async {
    final picker = ImagePicker();

    // tampilkan dialog pilihan sumber gambar
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Colors.blue),
                title: const Text('Ambil dari Kamera'),
                onTap: () async {
                  Navigator.pop(context);
                  final pickedFile = await picker.pickImage(
                    source: ImageSource.camera,
                    imageQuality: 80,
                  );
                  if (pickedFile != null) {
                    setState(() {
                      _selectedImage = File(pickedFile.path);
                    });
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: Colors.green),
                title: const Text('Pilih dari Galeri'),
                onTap: () async {
                  Navigator.pop(context);
                  final pickedFile = await picker.pickImage(
                    source: ImageSource.gallery,
                    imageQuality: 80,
                  );
                  if (pickedFile != null) {
                    setState(() {
                      _selectedImage = File(pickedFile.path);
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

  // --- SUBMIT FORM ---
  Future<void> _submitForm(BuildContext context) async {
    if (_formKey.currentState!.validate()) {


      final provider = Provider.of<ProviderProductCategory>(
        context,
        listen: false,
      );

      await provider.updateCategory(
        idCategory: widget.currentProduct.idKategori,
        context,
        idUser: dataGlobal.loginData?.data?.user?.idUser ?? 0,
        category: nameController.text,
        description: descController.text,
        isActive: _selectedStatus == 'Aktif' ? '1' : '0',
        imageFile: _selectedImage,
      );


      if (!mounted) return;

      // Reset form setelah sukses
      _formKey.currentState!.reset();
      setState(() {
        _selectedImage = null;
        _selectedStatus = 'Aktif';
      });
    }
  }

  // --- UI ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ubah Butiran Kategori')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // _buildSectionTitle('Gambar'),
              // const SizedBox(height: 8),
              // _buildImagePicker(),
              // const SizedBox(height: 24),

              _buildCustomTextField(
                controller: nameController,
                labelText: 'Nama Kategori',
                hintText: 'Masukkan nama kategori',
              ),
              const SizedBox(height: 16),

              _buildCustomTextField(
                controller: descController,
                labelText: 'Keterangan Kategori',
                hintText: 'Masukkan keterangan kategori',
              ),

              const SizedBox(height: 16),

              _buildSectionTitle('Status'),
              const SizedBox(height: 8),
              _buildStatusDropdown(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Consumer<ProviderProductCategory>(
        builder: (context, provider, _) {
          return Padding(
            padding: EdgeInsetsGeometry.all(20),
            child: PrimaryButton(
              label: provider.isLoadingPostCategory
                  ? 'Mengirim...'
                  : 'Tukar',
              onPressed: () {
                _submitForm(context);
              },
            ),
          );
        },
      ),
    );
  }

  // --- CUSTOM WIDGETS ---
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    );
  }

  Widget _buildImagePicker() {
    return Row(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: _selectedImage != null
              ? ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.file(_selectedImage!, fit: BoxFit.cover),
          )
              : Center(
            child: Icon(
              Icons.camera_alt_outlined,
              color: Colors.grey.shade400,
              size: 40,
            ),
          ),
        ),
        const SizedBox(width: 16),
        ElevatedButton(
          onPressed: _pickImage,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey[200],
            foregroundColor: Colors.black87,
            elevation: 0,
          ),
          child: const Text('Tukar Gambar'),
        ),
      ],
    );
  }

  Widget _buildCustomTextField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(labelText),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hintText,
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return '$labelText tidak boleh kosong';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildStatusDropdown() {
    return DropdownButtonFormField<String>(
      borderRadius: BorderRadius.circular(15),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.grey),
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      value: _selectedStatus,
      items: _statusOptions.map((String value) {
        // Tentukan warna teks berdasarkan status
        final color = value == 'Aktif' ? Colors.green : Colors.red;
        return DropdownMenuItem<String>(
          value: value,
          child: Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      }).toList(),
      onChanged: (String? newValue) {
        if (newValue != null) {
          setState(() {
            _selectedStatus = newValue;
          });
        }
      },
      // Tambahkan gaya teks untuk nilai yang sedang dipilih
      style: TextStyle(
        color: _selectedStatus == 'Aktif' ? Colors.green : Colors.red,
        fontWeight: FontWeight.bold,
      ),
    );
  }

}
