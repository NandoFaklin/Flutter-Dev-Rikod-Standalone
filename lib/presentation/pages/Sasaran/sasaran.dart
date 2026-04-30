import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../../../core/constants/app_color.dart';

class SasaranPage extends StatefulWidget {
  const SasaranPage({super.key});

  @override
  State<SasaranPage> createState() => _SasaranPageState();
}

class _SasaranPageState extends State<SasaranPage>
    with SingleTickerProviderStateMixin {


  late TabController _tabController;

  // Data contoh (bisa diambil dari API nantinya)
  final Map<String, Map<String, dynamic>> data = {
    "Harian": {
      "pendapatanTarget": 200.0,
      "pendapatanTercapai": 150.0,
      "resitTarget": 6,
      "resitTercapai": 3,
      "label": "Didapatkan Hari ini",
    },
    "Mingguan": {
      "pendapatanTarget": 1000.0,
      "pendapatanTercapai": 400.0,
      "resitTarget": 30,
      "resitTercapai": 10,
      "label": "Didapatkan Minggu ini",
    },
    "Bulanan": {
      "pendapatanTarget": 4000.0,
      "pendapatanTercapai": 2100.0,
      "resitTarget": 120,
      "resitTercapai": 50,
      "label": "Didapatkan Bulan ini",
    },
    "Tahunan": {
      "pendapatanTarget": 48000.0,
      "pendapatanTercapai": 20000.0,
      "resitTarget": 1500,
      "resitTercapai": 600,
      "label": "Didapatkan Tahun ini",
    },
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  // Fungsi pop-up edit sasaran
  Future<void> _editSasaran(
      String tab, String type, num currentValue) async {
    final controller = TextEditingController(text: currentValue.toString());
    final result = await showDialog<num>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Ubah Sasaran $type"),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: "Masukkan jumlah sasaran",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Batal")),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
              onPressed: () {
                final value = num.tryParse(controller.text);
                if (value != null) {
                  Navigator.pop(context, value);
                }
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );

    if (result != null) {
      setState(() {
        if (type == "Pendapatan") {
          data[tab]!["pendapatanTarget"] = result;
        } else {
          data[tab]!["resitTarget"] = result;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sasaran"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: "Harian"),
            Tab(text: "Mingguan"),
            Tab(text: "Bulanan"),
            Tab(text: "Tahunan"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: data.keys.map((tab) {
          final item = data[tab]!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Card Pendapatan
                _buildCard(
                  title: "JUMLAH PENDAPATAN",
                  target: item["pendapatanTarget"],
                  achieved: item["pendapatanTercapai"],
                  label: item["label"],
                  color: primaryColor,
                  onEdit: () => _editSasaran(
                      tab, "Pendapatan", item["pendapatanTarget"]),
                ),
                const SizedBox(height: 16),
                // Card Resit
                _buildCard(
                  title: "JUMLAH RESIT",
                  target: item["resitTarget"],
                  achieved: item["resitTercapai"],
                  label: item["label"].toString().replaceAll("Didapatkan", "Dibuat"),
                  color: primaryColor,
                  onEdit: () =>
                      _editSasaran(tab, "Resit", item["resitTarget"]),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required num target,
    required num achieved,
    required String label,
    required Color color,
    required VoidCallback onEdit,
  }) {
    final progress = (achieved / target).clamp(0.0, 1.0);
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(title,
                    style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                SizedBox(width: 5,),
                Icon(CupertinoIcons.question_circle,size: 20,)
              ],
            ),
            const SizedBox(height: 8),
            Text('Sasaran : ',style: TextStyle(color: Colors.black54),),
            const SizedBox(height: 8),
            Text(
              target is double
                  ? "RM${target.toStringAsFixed(2)}"
                  : "$target Resit",
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "${achieved is double ? "RM${achieved.toStringAsFixed(2)}" : "$achieved Resit"} $label",
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: psqColor,
              color: color,
              minHeight: 40,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: onEdit,
              child: Container(
                padding: EdgeInsets.all(10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: ungumudaColor,
                  borderRadius: BorderRadius.circular(5)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(CupertinoIcons.pen,color: secondColor,),
                    SizedBox(width: 5,),
                    Text("Ubah Sasaran",style: TextStyle(color: secondColor),),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
