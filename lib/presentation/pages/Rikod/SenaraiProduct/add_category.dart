import 'dart:io';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/core/utilis/primary_button.dart';
import 'package:rikod_dev/data/provider/provider_product_category.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';

import '../../../../core/utilis/pop_verify.dart';
import '../../../../data/provider/provider_auth.dart';

class AddCategoryScreen extends StatefulWidget {
  const AddCategoryScreen({super.key});

  @override
  State<AddCategoryScreen> createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState extends State<AddCategoryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  File? _selectedImage;
  String _selectedStatus = 'Aktif';
  final List<String> _statusOptions = ['Aktif', 'Tidak Aktif'];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();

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


  Future<void> _cekVerify() async {
    final provider = Provider.of<ProviderAuth>(context, listen: false);
    await provider.cekVerifyEmail(context,'');

    final res = provider.verifyEmailResponse;

    if (res != null && res.message != 'User already verified') {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => VerifyPopup(
          onConfirm: () {
            provider.sendOtp(context);
          },
        ),
      );
    }else{
      _submitForm(context);
    }
  }

  Future<void> _submitForm(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      final provider = Provider.of<ProviderProductCategory>(
        context,
        listen: false,
      );

      await provider.postCategory(
        context,
        idUser:
            int.tryParse(
              dataGlobal.loginData?.data?.user?.idUser.toString() ?? '',
            ) ??
            0,
        category: _nameController.text,
        description: _descriptionController.text,
        isActive: _selectedStatus == 'Aktif' ? '1' : '0',
        imageFile: _selectedImage,
      );

      if (!mounted) return;

      // REFRESH DATA KATEGORI SETELAH SUKSES
      await provider.getCategories(context);

      // // KEMBALI KE HALAMAN SEBELUMNYA
      // Nav.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Kategori')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCustomTextField(
                controller: _nameController,
                labelText: 'Nama Kategori',
                hintText: 'Masukkan nama kategori',
              ),
              const SizedBox(height: 16),

              _buildCustomTextField(
                controller: _descriptionController,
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
            padding: const EdgeInsets.all(20),
            child: PrimaryButton(
              label: provider.isLoadingPostCategory
                  ? 'Mengirim...'
                  : 'Tambahkan',
              onPressed: () {
                _cekVerify();
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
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
              borderSide: const BorderSide(color: Colors.grey),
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
      style: TextStyle(
        color: _selectedStatus == 'Aktif' ? Colors.green : Colors.red,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
