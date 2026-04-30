import 'dart:io';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/add_category.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/core/utilis/primary_button.dart';
import 'package:rikod_dev/data/provider/provider_product_category.dart';
import '../../../../core/utilis/notification_utils.dart';
import '../../../../data/model/rikod/res_Get_Category.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();

  File? _selectedImage;
  String _selectedStatus = 'Aktif';
  String? _selectedCategoryId;

  final List<String> _statusOptions = ['Aktif', 'Tidak Aktif'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider =
      Provider.of<ProviderProductCategory>(context, listen: false);
      await provider.getCategories(context);

      final categories = provider.getCategoryResponse?.data?.data ?? [];
      if (categories.isEmpty) {
        NotificationUtils.showDialogError(
          context,
              () {
            Nav.toAll(AddCategoryScreen()); 
          },
          widget: const Text(
            'Sila isi kategori dahulu.',
            textAlign: TextAlign.center,
          ),
        );
      }
    });
  }


  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.blue),
              title: const Text('Ambil dari Kamera'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: Colors.green),
              title: const Text('Pilih dari Galeri'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source != null) {
      final pickedFile =
      await picker.pickImage(source: source, imageQuality: 80);
      if (pickedFile != null) {
        setState(() => _selectedImage = File(pickedFile.path));
      }
    }
  }

  Future<void> _submitForm(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Silakan pilih kategori')),
      );
      return;
    }

    final provider =
    Provider.of<ProviderProductCategory>(context, listen: false);

    await provider.postProduct(
      context,
      idUser: int.tryParse(
        dataGlobal.loginData?.data?.user?.idUser.toString() ?? '',
      ) ??
          0,
      idKategori: int.parse(_selectedCategoryId!),
      productName: _nameController.text.trim(),
      productDesc: _descriptionController.text.trim(),
      productPrice: double.tryParse(_priceController.text) ?? 0.0,
      productStock: int.tryParse(_stockController.text) ?? 0,
      isActive: _selectedStatus == 'Aktif' ? '1' : '0',
      imageFile: _selectedImage ?? null,
    );

    if (!mounted) return;

    // REFRESH DATA SETELAH SUKSES
    await provider.getProducts(context);
    
    // // KEMBALI KE HALAMAN SEBELUMNYA
    // Nav.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Produk')),
      body: Consumer<ProviderProductCategory>(
        builder: (context, provider, _) {
          final categories = provider.getCategoryResponse?.data?.data ?? [];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCustomTextField(
                    controller: _nameController,
                    labelText: 'Nama Produk',
                    hintText: 'Masukkan nama produk',
                  ),
                  const SizedBox(height: 16),

                  _buildCustomTextField(
                    controller: _descriptionController,
                    labelText: 'Keterangan Produk',
                    hintText: 'Masukkan keterangan produk',
                  ),
                  const SizedBox(height: 16),

                  _buildSectionTitle('Status'),
                  const SizedBox(height: 8),
                  _buildStatusDropdown(),
                  const SizedBox(height: 16),

                  _buildSectionTitle('Kategori'),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      hintText: provider.isLoadingGetCategory
                          ? 'Memuat kategori...'
                          : 'Pilih kategori',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    value: _selectedCategoryId,
                    items: categories.isEmpty
                        ? []
                        : categories
                        .map((cat) => DropdownMenuItem<String>(
                      value: cat.idKategori.toString(),
                      child: Text(cat.kategoriName ?? '-'),
                    ))
                        .toList(),
                    onChanged: provider.isLoadingGetCategory
                        ? null
                        : (val) => setState(() => _selectedCategoryId = val),
                    validator: (value) =>
                    value == null ? 'Silakan pilih kategori' : null,
                  ),
                  const SizedBox(height: 16),

                  _buildPriceField(),
                  const SizedBox(height: 16),

                  _buildCustomTextField(
                    controller: _stockController,
                    labelText: 'Stok',
                    hintText: 'Masukkan jumlah stok',
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Stok tidak boleh kosong';
                      }
                      final stock = int.tryParse(value);
                      if (stock == null || stock <= 0) {
                        return 'Stok harus lebih dari 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  PrimaryButton(
                    label: provider.isLoadingPostProduct
                        ? 'Mengirim...'
                        : 'Tambahkan Produk',
                    onPressed: provider.isLoadingPostProduct
                        ? () {}
                        : () => _submitForm(context),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) => Text(
    title,
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
  );

  Widget _buildCustomTextField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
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
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          validator: validator ??
                  (value) {
                if (value == null || value.isEmpty) {
                  return '$labelText tidak boleh kosong';
                }
                return null;
              },
        ),
      ],
    );
  }

  Widget _buildPriceField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Harga'),
        const SizedBox(height: 8),
        TextFormField(
          controller: _priceController,
          keyboardType:
          const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            prefixText: 'RM ',
            hintText: 'Masukkan harga',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Harga tidak boleh kosong';
            }
            final price = double.tryParse(value);
            if (price == null || price <= 0) {
              return 'Harga harus lebih dari 0';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildStatusDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedStatus,
      items: _statusOptions.map((String value) {
        final color = value == 'Aktif' ? Colors.green : Colors.red;
        return DropdownMenuItem<String>(
          value: value,
          child: Text(
            value,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        );
      }).toList(),
      onChanged: (val) => setState(() => _selectedStatus = val!),
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
