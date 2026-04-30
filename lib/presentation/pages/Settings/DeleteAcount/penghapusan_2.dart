import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/presentation/pages/Settings/DeleteAcount/penghapusan_3.dart';
import 'package:flutter/material.dart';

class Penghapusan2 extends StatefulWidget {
  const Penghapusan2({super.key});

  @override
  State<Penghapusan2> createState() => _Penghapusan2State();
}

class _Penghapusan2State extends State<Penghapusan2> {
  // state untuk checkbox
  bool datappk = false;
  bool rkco = false;
  bool myjazz = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Penghapusan Akaun"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomCheckboxTile(
              value: datappk,
              onChanged: (val) {
                setState(() => datappk = val ?? false);
              },
              title: "Penghapusan Data dari DATAPPK",
              psqColor: psqColor,
              primaryColor: primaryColor,
            ),
            CustomCheckboxTile(
              value: rkco,
              onChanged: (val) {
                setState(() => rkco = val ?? false);
              },
              title: "Penghapusan Data RKCO",
              psqColor: psqColor,
              primaryColor: primaryColor,
            ),
            CustomCheckboxTile(
              value: myjazz,
              onChanged: (val) {
                setState(() => myjazz = val ?? false);
              },
              title: "Penghapusan Data MyJazz",
              psqColor: psqColor,
              primaryColor: primaryColor,
            ),
            const SizedBox(height: 16),
            const Text(
              "Meneruskan akan memerlukan verifikasi emel untuk menghapus akaun anda",
              style: TextStyle(fontSize: 14),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (datappk || rkco || myjazz) // aktif jika ada yg dipilih
                    ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Penghapusan3(),
                    ),
                  );
                }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text("Saya Bersetuju",style: TextStyle(color: Colors.white),),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class CustomCheckboxTile extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final String title;

  final Color psqColor;
  final Color primaryColor;

  const CustomCheckboxTile({
    super.key,
    required this.value,
    required this.onChanged,
    required this.title,
    required this.psqColor,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6), // jarak antar tile
      padding: const EdgeInsets.all(10), // padding isi
      decoration: BoxDecoration(
        color: psqColor, // background tile
        borderRadius: BorderRadius.circular(8),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          checkboxTheme: CheckboxThemeData(
            fillColor: MaterialStateProperty.resolveWith<Color>(
                  (states) {
                if (states.contains(MaterialState.selected)) {
                  return primaryColor; // warna saat dicentang
                }
                return Colors.transparent; // kosong saat tidak dicentang
              },
            ),
            checkColor: MaterialStateProperty.all<Color>(Colors.white),
            side: BorderSide(color: primaryColor, width: 2), // garis checkbox
          ),
        ),
        child: CheckboxListTile(
          value: value,
          onChanged: onChanged,
          title: Text(title),
          controlAffinity: ListTileControlAffinity.trailing,
          contentPadding: EdgeInsets.zero, // padding biar ikut container
        ),
      ),
    );
  }
}

