import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/data/provider/provider_rikod.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';

class TetapanPerniaagan extends StatefulWidget {
  const TetapanPerniaagan({super.key});

  @override
  State<TetapanPerniaagan> createState() => _TetapanPerniaaganState();
}

class _TetapanPerniaaganState extends State<TetapanPerniaagan> {
  final companyNameC = TextEditingController();
  final licenseC = TextEditingController();
  final phoneC = TextEditingController();
  final addressC = TextEditingController();
  final postcodeC = TextEditingController();
  final emailC = TextEditingController();
  final ownerC = TextEditingController();

  int? selectedCategory;
  int? selectedCountry;
  int? selectedState;
  int? selectedCity;

  bool _isInit = false;
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = context.read<ProviderRikod>();
      provider.getCompany(context);
      provider.getCategoryCompany(context);
      provider.getCountry(context);
    });
  }

  void _clearForm() {
    companyNameC.clear();
    licenseC.clear();
    phoneC.clear();
    addressC.clear();
    postcodeC.clear();
    emailC.clear();
    ownerC.clear();

    selectedCategory = null;
    selectedCountry = null;
    selectedState = null;
    selectedCity = null;

    _isInit = false; // PENTING
  }


  Future<void> _fillFromCompany(ProviderRikod prov) async {
    final company = prov.companyResponse?.data?.first;
    if (company == null) return;

    // TEXTFIELD (AMAN LANGSUNG)
    companyNameC.text = company.companyName ?? '';
    licenseC.text = company.numberLisence ?? '';
    phoneC.text = company.companyTelp ?? '';
    addressC.text = company.companyAddress ?? '';
    postcodeC.text = company.companyPostcode ?? '';
    emailC.text = company.companyEmail ?? '';
    ownerC.text = company.ownerName ?? '';

    // CATEGORY
    selectedCategory = int.tryParse(company.idCategoryCompany ?? '');

    // COUNTRY
    selectedCountry = int.tryParse(company.idCountry);

    // LOAD STATE
    await prov.getState(context, company.idCountry);

    // STATE
    selectedState = int.tryParse(company.idState);

    // LOAD CITY
    await prov.getCity(context, company.idState);

    // CITY
    selectedCity = int.tryParse(company.idCity);

    setState(() {});
  }


  @override
  void dispose() {
    companyNameC.dispose();
    licenseC.dispose();
    phoneC.dispose();
    addressC.dispose();
    postcodeC.dispose();
    emailC.dispose();
    ownerC.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Consumer<ProviderRikod>(
      builder: (context, prov, _) {
        if (!_isInit &&
            !prov.isLoadingCompany &&
            prov.companyResponse?.data?.isNotEmpty == true) {
          _isInit = true;
          Future.microtask(() => _fillFromCompany(prov));
        }



        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            title: const Text(
              'Profil',
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
            actions: [
              TextButton(
                onPressed: () => Nav.back(),
                child: const Text(
                  'Batalkan Perubahan',
                  style: TextStyle(
                    color: Color(0xFFB71C1C),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Identiti Perniagaan',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                _Input(label: 'Nama Perniagaan', controller: companyNameC),
                _Input(label: 'No. Pendaftaran', controller: licenseC),

                /// CATEGORY
                prov.isLoadingCategoryCompany
                    ? const _DropdownLoading(label: 'Kategori Perniagaan')
                    : _Dropdown<int>(
                  label: 'Kategori Perniagaan',
                  value: selectedCategory,
                  items: prov.categoryCompanyResponse?.data
                      .map((e) => DropdownMenuItem(
                    value: e.id,
                    child: Text(e.category),
                  ))
                      .toList() ??
                      [],
                  onChanged: (v) => setState(() => selectedCategory = v),
                ),

                _Input(label: 'No. Telefon', controller: phoneC),
                _Input(label: 'Alamat Perniagaan', controller: addressC),
                _Input(label: 'Poskod', controller: postcodeC),

                /// COUNTRY
                prov.isLoadingCountry
                    ? const _DropdownLoading(label: 'Negara')
                    : _Dropdown<int>(
                  label: 'Negara',
                  value: selectedCountry,
                  items: prov.countryResponse?.data
                      .map((e) => DropdownMenuItem(
                    value: e.idCountry,
                    child: Text(e.countryName),
                  ))
                      .toList() ??
                      [],
                  onChanged: (v) {
                    setState(() {
                      selectedCountry = v;
                      selectedState = null;
                      selectedCity = null;
                    });
                    prov.getState(context, v.toString());
                  },
                ),

                /// STATE
                prov.isLoadingState
                    ? const _DropdownLoading(label: 'Negeri')
                    : _Dropdown<int>(
                  label: 'Negeri',
                  value: selectedState,
                  items: prov.stateResponse?.data
                      .map((e) => DropdownMenuItem(
                    value: e.idState,
                    child: Text(e.stateName),
                  ))
                      .toList() ??
                      [],
                  onChanged: (v) {
                    setState(() {
                      selectedState = v;
                      selectedCity = null;
                    });
                    prov.getCity(context, v.toString());
                  },
                ),

                /// CITY
                prov.isLoadingCity
                    ? const _DropdownLoading(label: 'Daerah')
                    : _Dropdown<int>(
                  label: 'Daerah',
                  value: selectedCity,
                  items: prov.cityResponse?.data
                      .map((e) => DropdownMenuItem(
                    value: e.idCity,
                    child: Text(e.cityName),
                  ))
                      .toList() ??
                      [],
                  onChanged: (v) => setState(() => selectedCity = v),
                ),

                const SizedBox(height: 30),

                /// SUBMIT
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: prov.isLoadingUpdateCompany
                        ? null
                        : () async {
                      final success = await prov.updateCompany(
                        context,
                        companyName: companyNameC.text,
                        numberLisence: licenseC.text,
                        idCategoryCompany: selectedCategory.toString(),
                        companyAddress: addressC.text,
                        companyPostcode: postcodeC.text,
                        companyEmail: emailC.text,
                        companyTelp: phoneC.text,
                        idCity: selectedCity.toString(),
                        idState: selectedState.toString(),
                        idCountry: selectedCountry.toString(),
                        ownerName: ownerC.text,
                        signName: 'CEO',
                        signPosition: 'Chief Executive Officer',
                      );

                      if (success) {
                        _clearForm(); // 🔥 RESET FORM
                        await prov.getCompany(context); // 🔥 AMBIL DATA BARU
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7E57C2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: prov.isLoadingUpdateCompany
                        ? const CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    )
                        : const Text(
                      'Simpan Perubahan',
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Input extends StatelessWidget {
  final String label;
  final TextEditingController controller;

  const _Input({required this.label, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0))),
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: InputBorder.none,
        ),
      ),
    );
  }
}

class _Dropdown<T> extends StatelessWidget {
  final String label;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const _Dropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0))),
      ),
      child: DropdownButtonFormField<T>(
        value: value,
        isExpanded: true,
        items: items,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          border: InputBorder.none,
        ),
      ),
    );
  }
}

class _DropdownLoading extends StatelessWidget {
  final String label;
  const _DropdownLoading({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          const CircularProgressIndicator(strokeWidth: 2),
        ],
      ),
    );
  }
}
