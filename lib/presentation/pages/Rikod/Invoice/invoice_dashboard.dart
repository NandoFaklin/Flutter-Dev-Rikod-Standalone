import 'package:rikod_dev/presentation/pages/Rikod/Invoice/partial_list.dart';
import 'package:rikod_dev/presentation/pages/Rikod/Invoice/unpaid_list.dart';
import 'package:flutter/material.dart';

class InvoiceDashboard extends StatelessWidget {
  const InvoiceDashboard({super.key});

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
              Tab(text: "UNPAID"),
              Tab(text: "PARTIAL PAYMENT"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            InvoiceUnpaidPage(),          // class di file lain
            InvoicePartialPage(),  // class di file lain
          ],
        ),
      ),
    );
  }
}
