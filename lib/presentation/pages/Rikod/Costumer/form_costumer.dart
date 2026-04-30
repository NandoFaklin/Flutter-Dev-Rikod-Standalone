import 'dart:io';
import 'package:provider/provider.dart';
import 'package:rikod_dev/data/provider/provider_customer.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class FormCostumer extends StatefulWidget {
  const FormCostumer({super.key});

  @override
  State<FormCostumer> createState() => _FormCostumerState();
}

class _FormCostumerState extends State<FormCostumer> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  File? _imageFile;

  // Fungsi untuk memilih gambar
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery, // bisa juga ImageSource.camera
      imageQuality: 70,
    );

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Maklumat Pelanggan"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔘 Image Picker Lingkaran Besar
              // Center(
              //   child: GestureDetector(
              //     onTap: _pickImage,
              //     child: CircleAvatar(
              //       radius: 60,
              //       backgroundColor: Colors.grey[200],
              //       backgroundImage:
              //       _imageFile != null ? FileImage(_imageFile!) : null,
              //       child: _imageFile == null
              //           ? const Icon(
              //         Icons.camera_alt,
              //         size: 50,
              //         color: Colors.grey,
              //       )
              //           : null,
              //     ),
              //   ),
              // ),
              // const SizedBox(height: 16),

              // Nama
              const Text("Nama"),
              const SizedBox(height: 4),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  hintText: "Masukkan nama",
                ),
                validator: (value) =>
                value!.isEmpty ? "Nama wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // Nombor Telefon
              const Text("Nombor Telefon"),
              const SizedBox(height: 4),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  hintText: "Masukkan nombor telefon",
                ),
                validator: (value) =>
                value!.isEmpty ? "Nombor telefon wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // Emel
              const Text("Emel"),
              const SizedBox(height: 4),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  hintText: "Masukkan alamat email",
                ),
              ),
              const SizedBox(height: 16),

              // Alamat
              const Text("Alamat"),
              const SizedBox(height: 4),
              TextFormField(
                controller: _addressController,
                maxLines: 3,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.home),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  hintText: "Masukkan alamat",
                ),
              ),
              const Spacer(),

              // Tombol Simpan
              Consumer<ProviderCustomer>(
                builder: (context, provider, _) {
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: provider.isLoadingCreate
                          ? null
                          : () async {
                        if (!_formKey.currentState!.validate()) return;

                        final idCompany =
                            dataGlobal.loginData?.data?.user?.companyId;

                        if (idCompany == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Company ID tidak ditemukan"),
                            ),
                          );
                          return;
                        }

                        final companyIdStr = dataGlobal.loginData?.data?.user?.companyId;
                        final int? companyId = int.tryParse(companyIdStr ?? '');

                        await provider.createCustomer(
                          context,
                          idCompany: companyId!,
                          customerName: _nameController.text.trim(),
                          customerTelp: _phoneController.text.trim(),
                          customerEmail: _emailController.text.trim(),
                          customerAddress: _addressController.text.trim(),
                          customerImage: _imageFile?.path ?? '',
                        );

                        if (provider.createResponse != null) {
                          // refresh list customer
                          context.read<ProviderCustomer>()
                              .getCustomers(context);

                          Navigator.pop(context);
                        }
                      },
                      child: provider.isLoadingCreate
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : const Text(
                        "Simpan",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                },
              ),

            ],
          ),
        ),
      ),
    );
  }
}
