import 'dart:io';
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/data/provider/provider_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../../core/utilis/app_bar.dart';
import '../../../../data/provider/provider_mybazzar.dart';
import '../../../../data/model/mybazzar/res_get_business_activity.dart';
import '../../../../data/model/mybazzar/res_get_business_category.dart';
import '../../../data/model/auth/res_business.dart';

class TetapanPerhubungan extends StatefulWidget {
  const TetapanPerhubungan({super.key});

  @override
  State<TetapanPerhubungan> createState() => _TetapanPerhubunganState();
}

class _TetapanPerhubunganState extends State<TetapanPerhubungan> {
  File? _selectedAvatarFile;
  final ImagePicker _picker = ImagePicker();

  // controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  String? selectedActivityId;
  String? selectedCategoryId;
  String? typeController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider1 = Provider.of<ProviderAuth>(context, listen: false);
      provider1.getBusinessType(context);
      final provider = Provider.of<ProviderMyBazzar>(context, listen: false);

      provider.getBusiness(context).then((_) {
        final data = provider.businessData?.data.isNotEmpty == true
            ? provider.businessData!.data.first
            : null;
        if (data != null) {
          nameController.text = data.nameBusiness ?? '';
          typeController = data.typeBusiness ?? '';
          emailController.text = data.emailBusiness ?? '';
          phoneController.text = data.phoneNumberBusiness ?? '';
          addressController.text = data.addressBusiness ?? '';
          selectedActivityId = data.idActivityBusiness;
          selectedCategoryId = data.idCategoryBusiness;
        }
      });

      provider.getActivityBusiness(context);
      provider.getCategoryBusiness(context);
    });
  }

  Future _pickImage() async {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () async {
                Navigator.of(context).pop();
                final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
                if (pickedFile != null) _setSelectedImage(File(pickedFile.path));
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () async {
                Navigator.of(context).pop();
                final pickedFile = await _picker.pickImage(source: ImageSource.camera);
                if (pickedFile != null) _setSelectedImage(File(pickedFile.path));
              },
            ),
          ],
        ),
      ),
    );
  }

  void _setSelectedImage(File file) {
    setState(() {
      _selectedAvatarFile = file;
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderMyBazzar>(context);

    return Scaffold(
      appBar: buildFormAppBar(context: context, title: 'Tetapan Perhubungan'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: _selectedAvatarFile != null
                      ? FileImage(_selectedAvatarFile!)
                      : provider.businessData?.data.isNotEmpty == true
                      ? NetworkImage('https://dev-mybzar.datappk.com/storage/'+provider.businessData!.data.first.imageBusiness ?? '') as ImageProvider
                      : const AssetImage('assets/images/man_236832.png'),
                ),
              ),
            ),
            const SizedBox(height: 24),
            CustomTextField(label: 'Nama Perniagaan', controller: nameController),
            const SizedBox(height: 15),
            Consumer<ProviderAuth>(
              builder: (context, provider, _) {
                return
                  buildDropdownWithLoading<BusinessType>(
                    label: '',
                    items: provider.businessResponse?.data ?? [],
                    getValue: (b) => b.idBusinessType.toString(),
                    getLabel: (b) => b.businessType,
                    onChanged: (val) => setState(() => typeController = val),
                    value: typeController,
                  );
              },
            ),
            const SizedBox(height: 15),
            CustomTextField(label: 'Emel Perniagaan', controller: emailController),
            const SizedBox(height: 15),
            CustomTextField(label: 'No. Telefon Perniagaan', controller: phoneController),
            const SizedBox(height: 15),

            // Aktiviti Perniagaan Dropdown
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text('Aktiviti Perniagaan', style: TextStyle(fontWeight: FontWeight.w500)),
            ),
            buildDropdownWithLoading<BusinessActivity>(
              label: '',
              items: provider.activityData?.data ?? [],
              getValue: (e) => e.id.toString(),
              getLabel: (e) => e.name,
              onChanged: (val) => setState(() => selectedActivityId = val),
              value: selectedActivityId,
            ),
            const SizedBox(height: 20),

            // Kategori Perniagaan Dropdown
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text('Jenis Kategori Perniagaan', style: TextStyle(fontWeight: FontWeight.w500)),
            ),
            buildDropdownWithLoading<BusinessCategory>(
              label: '',
              items: provider.categoryData?.data ?? [],
              getValue: (e) => e.id.toString(),
              getLabel: (e) => e.name,
              onChanged: (val) => setState(() => selectedCategoryId = val),
              value: selectedCategoryId,
            ),
            const SizedBox(height: 15),
            CustomTextField(label: 'Alamat Perniagaan', controller: addressController),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(10),
            child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor, // warna tombol
        foregroundColor: whiteColor,   // warna teks
        minimumSize: const Size(double.infinity, 50), // lebar penuh & tinggi
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: provider.isPostingBusiness
          ? null
          : () {
        provider.postBusiness(
          context,
          nameBusiness: nameController.text,
          typeBusiness: typeController,
          emailBusiness: emailController.text,
          phoneNumberBusiness: phoneController.text,
          idActivityBusiness: selectedActivityId,
          idCategoryBusiness: selectedCategoryId,
          addressBusiness: addressController.text,
          imageBusiness: _selectedAvatarFile,
        );
      },
      child: provider.isPostingBusiness
          ? const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          color: Colors.white,
          strokeWidth: 2,
        ),
      )
          : const Text(
        'Simpan',
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
            ),
          ),
    );
  }

  Widget buildDropdownWithLoading<T>({
    required String label,
    required List<T>? items,
    required String Function(T) getValue,
    required String Function(T) getLabel,
    required void Function(String?) onChanged,
    String? value,
  }) {
    final validValue = (items == null || items.isEmpty)
        ? null
        : items.any((e) => getValue(e) == value)
        ? value
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          value: validValue,
          onChanged: (items == null || items.isEmpty) ? null : onChanged,
          decoration: InputDecoration(
            labelText: label,
            filled: true,
            fillColor: Colors.white,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
          items: items == null || items.isEmpty
              ? [const DropdownMenuItem(value: "", child: Text("Memuat..."))]
              : items
              .map((e) => DropdownMenuItem(
            value: getValue(e),
            child: Text(getLabel(e)),
          ))
              .toList(),
        ),
        const Divider(thickness: 1, height: 1),
      ],
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool isReadOnly;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.isReadOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelMedium),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            readOnly: isReadOnly,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            decoration: const InputDecoration(),
          ),
          const Divider(thickness: 1, height: 1),
        ],
      ),
    );
  }
}
