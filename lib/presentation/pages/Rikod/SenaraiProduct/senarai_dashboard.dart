// lib/screens/dashboard_screen.dart

import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/tab_kategori.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/tab_produk.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/ubah_senarai.dart';
import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/provider/provider_product_category.dart';


class SenaraiDashboard extends StatefulWidget {
  const SenaraiDashboard({super.key});

  @override
  State<SenaraiDashboard> createState() => _SenaraiDashboardState();
}

class _SenaraiDashboardState extends State<SenaraiDashboard> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = context.read<ProviderProductCategory>();
      provider.getProducts(context);
      provider.getCategories(context);
    });
  }


  @override
  Widget build(BuildContext context) {


    // DefaultTabController adalah cara paling efisien untuk sinkronisasi TabBar dan TabBarView.
    return DefaultTabController(
      length: 2, // Jumlah tab
      child: Scaffold(
        appBar: AppBar(
          // Judul AppBar dikelola di masing-masing tab untuk presisi
          title: const _DynamicAppBarTitle(),
          leading: InkWell(
              onTap: () {
                Nav.toAll(RekodDashboard());
              },
              child: Icon(CupertinoIcons.back,color: primaryColor,)),
          bottom: TabBar(
            labelColor: primaryColor,
            unselectedLabelColor: Colors.grey[600],
            indicatorColor: primaryColor,
            indicatorWeight: 3,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            tabs: const [
              Tab(text: 'Produk'),
              Tab(text: 'Kategori'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // Konten dari masing-masing tab dipanggil di sini
            TabProduk(),
            TabKategori(),
          ],
        ),

      ),
    );
  }
}

// Widget privat untuk membuat judul AppBar dinamis sesuai tab yang aktif
class _DynamicAppBarTitle extends StatefulWidget {
  const _DynamicAppBarTitle();

  @override
  _DynamicAppBarTitleState createState() => _DynamicAppBarTitleState();
}

class _DynamicAppBarTitleState extends State<_DynamicAppBarTitle> {
  late final TabController _tabController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Mendapatkan instance TabController dari DefaultTabController terdekat
    _tabController = DefaultTabController.of(context);
    _tabController.addListener(_updateTitle);
  }

  @override
  void dispose() {
    _tabController.removeListener(_updateTitle);
    super.dispose();
  }

  void _updateTitle() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Judul berubah berdasarkan index tab yang aktif
    return Text(
      _tabController.index == 0 ? 'Senarai Produk' : 'Senarai Kategori',
    );
  }
}
