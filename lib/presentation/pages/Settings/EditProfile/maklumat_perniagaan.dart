import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utilis/app_bar.dart';
import '../../../../core/utilis/custom_dropdown.dart';
import '../../../../core/utilis/custom_field.dart';
import '../../../../core/utilis/editable_avatar.dart';
import '../../../../core/utilis/save_button.dart';
import '../../../../data/data_source/data_global.dart';
import '../../../../data/model/auth/res_bpt.dart';
import '../../../../data/model/auth/res_business.dart';
import '../../../../data/model/auth/res_bussinesactivity.dart';
import '../../../../data/model/auth/res_sub_activity.dart';
import '../../../../data/model/auth/res_tamu.dart';
import '../../../../data/provider/provider_auth.dart';

class MaklumatPeniagaan extends StatefulWidget {
  const MaklumatPeniagaan({super.key});

  @override
  State<MaklumatPeniagaan> createState() => _MaklumatPeniagaanState();
}

class _MaklumatPeniagaanState extends State<MaklumatPeniagaan> {
  final profile = dataGlobal.profileData;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<ProviderAuth>(context, listen: false);
      provider.getBpt(context);
      provider.getBusinessType(context);
      provider.getBusinessActivity(context);
      provider.getTamuDesa(context);
      provider.fetchSubActivity();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderAuth>(context);

    return Scaffold(
      appBar: buildFormAppBar(context: context, title: 'Maklumat Perniagaan'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Placeholder untuk logo
            const SizedBox(height: 10),
             CustomTextField(label: 'Nama Perniagaan', initialValue: profile?.nameOfBusiness ?? "", onChanged: (String value) {provider.setField("nameOfBusiness", value);},),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text('Pbt',style: TextStyle(fontWeight: FontWeight.w500),),
            ),
            Consumer<ProviderAuth>(
              builder: (context, provider, _) {
                return buildDropdownWithLoading<Bpt>(
                  label: "",
                  items: provider.bptResponse?.data,
                  getValue: (b) => b.id.toString(),
                  getLabel: (b) => b.fullname,
                  onChanged: (value) {
                    provider.setField("idPbt", value ?? "");
                  },
                  value: profile?.pbt.toString() ?? ""
                );
              },
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text('Jenis Pendaftaran Perniagaan',style: TextStyle(fontWeight: FontWeight.w500),),
            ),
            Consumer<ProviderAuth>(
              builder: (context, provider, _) {
                return buildDropdownWithLoading<BusinessType>(
                  label: "",
                  items: provider.businessResponse?.data,
                  getValue: (b) => b.idBusinessType.toString(),
                  getLabel: (b) => b.businessType,
                  onChanged: (value) {
                    provider.setField("businessType", value ?? "");
                  },
                    value: profile?.businessType.toString() ?? ""
                );
              },
            ),
            const SizedBox(height: 15),
             CustomTextField(label: 'Emel Perniagaan', initialValue: profile?.emailBusiness ?? "", onChanged: (String value) {provider.setField("businessEmail", value);},),
            const SizedBox(height: 15),
            CustomTextField(label: 'No. Telefon Perniagaan', initialValue: profile?.phoneNumberBusiness ?? "", onChanged: (String value) {provider.setField("businessPhone", value);},),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text('Aktiviti Perniagaan',style: TextStyle(fontWeight: FontWeight.w500),),
            ),
            Consumer<ProviderAuth>(
              builder: (context, provider, _) {
                return buildDropdownWithLoading<BusinessActivity>(
                  label: "",
                  items: provider.businessActivityResponse?.data, // ini List<VillageGuest>
                  getValue: (w) => w.idBusinessActivity.toString(),  // value unik
                  getLabel: (w) => w.businessActivity,  // teks yang tampil
                  onChanged: (value) {
                    provider.setField("businessActivity", value ?? "");
                  },
                    value: profile?.businessActivity.toString() ?? ""
                );
              },
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text('Jenis Kategori Perniagaan',style: TextStyle(fontWeight: FontWeight.w500),),
            ),
            Consumer<ProviderAuth>(
              builder: (context, provider, _) {
                return buildDropdownWithLoading<SubBusinessActivity>(
                  label: "",
                  items: provider.subActivityResponse?.data, // ini List<VillageGuest>
                  getValue: (e) => e.idSubBusinessActivity.toString(),  // value unik
                  getLabel: (e) => e.subBusinessActivity,  // teks yang tampil
                  onChanged: (value) {
                    provider.setField("subBusinessActivity", value ?? "");
                  },
                    value: profile?.categoryPeniagaan.toString() ?? ""
                );
              },
            ),
            const SizedBox(height: 15),
            if (dataGlobal.profileData?.villageGuests?.id != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text('Tamu Desa',style: TextStyle(fontWeight: FontWeight.w500),),
            ),
            if (dataGlobal.profileData?.villageGuests?.id != null)
            Consumer<ProviderAuth>(
              builder: (context, provider, _) {
                return buildDropdownWithLoading<VillageGuest>(
                  label: "",
                  items: provider.tamuResponse?.data, // ini List<VillageGuest>
                  getValue: (v) => v.id.toString(),  // value unik
                  getLabel: (v) => v.villageGuests,  // teks yang tampil
                  onChanged: (value) {
                    provider.setField("tamuDesa", value ?? "");
                  },
                    value: profile?.villageGuests?.id.toString() ?? ""
                );
              },
            ),
            // const CustomTextField(label: 'Alamat Perniagaan', initialValue: 'Jalan Masjid, Bandaran Berjaya, Kota Kinabalu'),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10),
        child: const SaveChangesButton(),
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
}