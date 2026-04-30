import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../../core/utilis/app_bar.dart';
import '../../../../core/utilis/custom_dropdown.dart';
import '../../../../core/utilis/custom_field.dart';
import '../../../../core/utilis/editable_avatar.dart';
import '../../../../core/utilis/save_button.dart';
import '../../../../data/data_source/data_global.dart';
import '../../../../data/model/auth/res_bumi_putra.dart';
import '../../../../data/model/auth/res_gender.dart';
import '../../../../data/model/auth/res_religion.dart';
import '../../../../data/model/auth/res_status.dart';
import '../../../../data/provider/provider_auth.dart';

class maklumatpersonal extends StatefulWidget {
  const maklumatpersonal({super.key});

  @override
  State<maklumatpersonal> createState() => _maklumatpersonalState();
}

class _maklumatpersonalState extends State<maklumatpersonal> {
  File? _selectedAvatarFile;
  final profile = dataGlobal.profileData; // ambil data profil global
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<ProviderAuth>(context, listen: false);
      provider.getGender(context);
      provider.getNation(context);
      provider.getReligion(context);
      provider.getBumiPutra(context);
      provider.getState(context);
      // pastikan tidak null saat ambil city
      final idState = dataGlobal.profileData?.state?.id.toString() ?? "1";
      provider.getCity(context, idState);
      provider.setField("idStatus", dataGlobal.profileData?.statusNative?.id.toString() ?? "");
      provider.setField("idState", dataGlobal.profileData?.state?.id.toString() ?? "");
      provider.setField("idCity", dataGlobal.profileData?.city?.id.toString() ?? "");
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

    final provider = context.read<ProviderAuth>();
    // provider.setPhoto(file); // ⬅️ PENTING
  }


  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderAuth>(context, listen: false);


    return Scaffold(
      appBar: buildFormAppBar(context: context, title: 'Maklumat Peribadi'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            GestureDetector( onTap: _pickImage, child: CircleAvatar( radius: 50, backgroundImage: _selectedAvatarFile != null ? FileImage(_selectedAvatarFile!) : profile?.photoProfile?.isNotEmpty == true ? NetworkImage(profile!.photoProfile!) as ImageProvider : const AssetImage('assets/images/man_236832.png'), ), ),

            const SizedBox(height: 24),
            CustomTextField(
              onChanged: (value) {
                provider.setField("fullname", value);
              },
              label: 'Nama',
              initialValue: profile?.fullname ?? '',
            ),
            CustomTextField(
              label: 'No IC',
              onChanged: (value) {
                provider.setField("mykad", value);
              },
              initialValue: profile?.noAhli ?? '',
              isReadOnly: true,
            ),
            Consumer<ProviderAuth>(
              builder: (context, provider, _) {
                return Column(
                  children: [
                    buildDropdownWithLoading<Gender>(
                      label: "Jantina",
                      items: provider.genderResponse?.data,
                      getValue: (g) => g.idGender.toString(),
                      getLabel: (g) => g.gender,
                      onChanged: (value) {
                        provider.setField("idGender", value ?? "");
                      },
                      value: profile?.gender?.id.toString(),
                    ),
                  ],
                );
              },
            ),
            CustomTextField(
              label: 'Emel',
              onChanged: (value) {
                provider.setField("email", value);
              },
              initialValue: profile?.email ?? '',
            ),
            CustomTextField(
              label: 'No. Telefon',
              onChanged: (value) {
                provider.setField("phone", value);
              },
              initialValue: profile?.phoneNumber ?? '',
            ),
            Consumer<ProviderAuth>(
              builder: (context, provider, _) {
                return Column(
                  children: [
                    const SizedBox(height: 15),
                    buildDropdownWithLoading<Religion>(
                      label: "Agama",
                      items: provider.religionResponse?.data,
                      getValue: (r) => r.idReligion.toString(),
                      getLabel: (r) => r.religion,
                      onChanged: (value) {
                        provider.setField("idReligion", value ?? "");
                      },
                      value: profile?.religion?.id.toString(),
                    ),
                    const SizedBox(height: 15),
                    buildDropdownWithLoading<BumiPutra>(
                      label: "Status",
                      items: provider.bumiPutraResponse?.data,
                      getValue: (q) => q.idStatusNative.toString(),
                      getLabel: (q) => q.statusNative.toString(),
                      onChanged: (value) {
                        provider.setField("idStatus", value ?? "");
                      },
                      value: profile?.statusNative?.id.toString(),
                    ),
                    const SizedBox(height: 15),

                    // Negeri
                    buildDropdownWithLoading1<String>(
                      label: "Negeri",
                      items: provider.stateResponse?.data
                          ?.map(
                            (e) => DropdownMenuItem(
                          value: e.idState.toString(),
                          child: Text(e.state),
                        ),
                      )
                          .toList(),
                      value: profile?.state?.id.toString(),
                      onChanged: (value) {
                        provider.setField("idState", value ?? "");
                        provider.getCity(context, value ?? "");
                        provider.getParliament(context, value ?? "");
                      },
                      isLoading: provider.stateResponse == null,
                    ),
                    const SizedBox(height: 15),

                    // Daerah
                    buildDropdownWithLoading1<String>(
                      label: "Daerah",
                      items: provider.cityResponse?.data
                          ?.map(
                            (e) => DropdownMenuItem(
                          value: e.idCity.toString(),
                          child: Text(e.city),
                        ),
                      )
                          .toList(),
                      value: profile?.city?.id.toString(),
                      onChanged: (value) {
                        provider.setField("idCity", value ?? "");
                      },
                      isLoading: provider.cityResponse == null,
                    ),
                  ],
                );
              },
            ),
            CustomTextField(
              label: 'Alamat',
              initialValue: profile?.address ?? '',
              onChanged: (value) {
                provider.setField("address", value ?? "");
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: const SaveChangesButton(),
      ),
    );
  }
  // 🔹 buildDropdownWithLoading dengan tampilan mirip CustomTextField
  Widget buildDropdownWithLoading<T>({
    required String label,
    required List<T>? items,
    required String Function(T) getValue,
    required String Function(T) getLabel,
    required void Function(String?) onChanged,
    String? value,
    bool isError = false,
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
            border: InputBorder.none,       // hilangkan border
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
        const Divider(thickness: 1, height: 1), // divider sama seperti CustomTextField
      ],
    );
  }

// 🔹 buildDropdownWithLoading1 dengan tampilan mirip CustomTextField
  Widget buildDropdownWithLoading1<T>({
    required String label,
    required List<DropdownMenuItem<T>>? items,
    required T? value,
    required void Function(T?) onChanged,
    bool isError = false,
    bool isLoading = false,
  }) {
    final validValue = (items == null || items.isEmpty)
        ? null
        : items.any((item) => item.value == value)
        ? value
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<T>(
          value: validValue,
          onChanged: (isLoading || items == null || items.isEmpty) ? null : onChanged,
          decoration: InputDecoration(
            labelText: label,
            filled: true,
            fillColor: Colors.white,
            border: InputBorder.none,       // hilangkan border
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
          items: isLoading
              ? [const DropdownMenuItem(value: null, child: Text("Memuat..."))]
              : items == null || items.isEmpty
              ? [const DropdownMenuItem(value: null, child: Text("Tiada data"))]
              : items,
        ),
        const Divider(thickness: 1, height: 1), // divider tipis
      ],
    );
  }


// // 🔹 versi buildDropdownWithLoading tetap sama
  // Widget buildDropdownWithLoading<T>({
  //   required String label,
  //   required List<T>? items,
  //   required String Function(T) getValue,
  //   required String Function(T) getLabel,
  //   required void Function(String?) onChanged,
  //   String? value,
  //   bool isError = false,
  // }) {
  //   final validValue = (items == null || items.isEmpty)
  //       ? null
  //       : items.any((e) => getValue(e) == value)
  //       ? value
  //       : null;
  //
  //   return DropdownButtonFormField<String>(
  //     value: validValue,
  //     decoration: InputDecoration(
  //       labelText: label,
  //       filled: true,
  //       fillColor: Colors.grey[100],
  //     ),
  //     items: items == null || items.isEmpty
  //         ? [const DropdownMenuItem(value: "", child: Text("Memuat..."))]
  //         : items
  //         .map((e) => DropdownMenuItem(
  //       value: getValue(e),
  //       child: Text(getLabel(e)),
  //     ))
  //         .toList(),
  //     onChanged: (items == null || items.isEmpty) ? null : onChanged,
  //   );
  // }
  //
  // // 🔹 versi buildDropdownWithLoading1 AMAN dari error duplikat/null
  // Widget buildDropdownWithLoading1<T>({
  //   required String label,
  //   required List<DropdownMenuItem<T>>? items,
  //   required T? value,
  //   required void Function(T?) onChanged,
  //   bool isError = false,
  //   bool isLoading = false,
  // }) {
  //   final validValue = (items == null || items.isEmpty)
  //       ? null
  //       : items.any((item) => item.value == value)
  //       ? value
  //       : null;
  //
  //   if (isLoading) {
  //     return DropdownButtonFormField<T>(
  //       value: null,
  //       decoration: InputDecoration(
  //         labelText: label,
  //         filled: true,
  //         fillColor: Colors.grey[100],
  //       ),
  //       items: const [
  //         DropdownMenuItem(value: null, child: Text("Memuat...")),
  //       ],
  //       onChanged: null,
  //     );
  //   }
  //
  //   if (items == null || items.isEmpty) {
  //     return DropdownButtonFormField<T>(
  //       value: null,
  //       decoration: InputDecoration(
  //         labelText: label,
  //         filled: true,
  //         fillColor: Colors.grey[100],
  //       ),
  //       items: const [
  //         DropdownMenuItem(value: null, child: Text("Tiada data")),
  //       ],
  //       onChanged: null,
  //     );
  //   }
  //
  //   return DropdownButtonFormField<T>(
  //     value: validValue,
  //     decoration: InputDecoration(
  //       labelText: label,
  //       filled: true,
  //       fillColor: Colors.grey[100],
  //       border: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8),
  //         borderSide: BorderSide(
  //           color: isError ? Colors.red : Colors.grey.shade400,
  //         ),
  //       ),
  //       enabledBorder: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8),
  //         borderSide: BorderSide(
  //           color: isError ? Colors.red : Colors.grey.shade400,
  //         ),
  //       ),
  //       focusedBorder: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8),
  //         borderSide: BorderSide(
  //           color: isError ? Colors.red : Colors.blue,
  //           width: 1.8,
  //         ),
  //       ),
  //     ),
  //     items: items,
  //     onChanged: onChanged,
  //   );
  // }
}
