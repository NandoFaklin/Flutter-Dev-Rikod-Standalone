import 'package:rikod_dev/presentation/pages/Dompet/pemasukan_list.dart';
import 'package:rikod_dev/presentation/pages/Dompet/pengeluaran_list.dart';
import 'package:flutter/material.dart';

class DompetDashboard extends StatefulWidget {
  const DompetDashboard({super.key});

  @override
  State<DompetDashboard> createState() => _DompetDashboardState();
}

class _DompetDashboardState extends State<DompetDashboard> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // jumlah tab
      child: Scaffold(
        appBar: AppBar(
          title: const Text("List Inbois"),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          bottom: const TabBar(
            indicatorColor: Colors.pink, // warna garis bawah tab
            labelColor: Colors.black, // warna text aktif
            unselectedLabelColor: Colors.grey, // warna text tidak aktif
            tabs: [
              Tab(text: "Pemasukan"),
              Tab(text: "Pengeluaran"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            PemasukanList(),          // class di file lain
            PengeluaranList(),  // class di file lain
          ],
        ),
      ),
    );
  }
}
