import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utilis/app_bar.dart';
import '../../../../core/utilis/custom_dropdown.dart';
import '../../../../core/utilis/save_button.dart';
import '../../../../data/data_source/data_global.dart';
import '../../../../data/model/auth/res_get_education.dart';
import '../../../../data/model/auth/res_get_study.dart';
import '../../../../data/provider/provider_auth.dart';

class MaklumatPendidikan extends StatefulWidget {
  const MaklumatPendidikan({super.key});

  @override
  State<MaklumatPendidikan> createState() => _MaklumatPendidikanState();
}

class _MaklumatPendidikanState extends State<MaklumatPendidikan> {
  final profile = dataGlobal.profileData; // ambil data profil global

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<ProviderAuth>(context, listen: false);
      provider.fetchEducation();
      provider.fetchStudy();
      // pastikan tidak null saat ambil city
    });
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderAuth>(context);
    return Scaffold(
      appBar: buildFormAppBar(context: context, title: 'Maklumat Pendidikan'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children:  [
            Consumer<ProviderAuth>(
              builder: (context, provider, _) {
                return Column(
                  children: [
                    buildDropdownWithLoading<TarafPendidikan>(
                      label: "Taraf Pendidikan",
                      items: provider.educationResponse?.data,
                      getValue: (g) => g.id.toString(),
                      getLabel: (g) => g.name,
                      onChanged: (value) {
                        provider.setField("education", value ?? "");
                      },
                      value: profile?.statusEducation?.id.toString(),
                    ),
                    SizedBox(height: 15,),
                    buildDropdownWithLoading<Study>(
                      label: "Bidang",
                      items: provider.studyResponse?.data,
                      getValue: (r) => r.idStudy.toString(),
                      getLabel: (r) => r.study,
                      onChanged: (value) {
                        provider.setField("study", value ?? "");
                      },
                      value: profile?.study?.id.toString(),
                    ),
                  ],
                );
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
}