import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/presentation/pages/MyBazzar/mybazzar_dashboard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/utilis/nav_utils.dart';
import '../../../data/provider/provider_mybazzar.dart';
import 'add_product.dart';
import 'detail_jualan.dart';

class JualanSayaPage extends StatefulWidget {

  @override
  State<JualanSayaPage> createState() => _JualanSayaPageState();
}

class _JualanSayaPageState extends State<JualanSayaPage> {
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = context.read<ProviderMyBazzar>();
      provider.getProductList(context,false);
    });

    _searchController.addListener(() {
      setState(() {
        searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bazzarsecondColor,
        leading: IconButton(onPressed: () => Nav.toAll(MyBazzarDashboard()), icon: Icon(Icons.arrow_back_outlined,)),
        title: Row(
          children: [
            Image.asset("assets/images/logo-mybazzar.png", height: 30),
            const SizedBox(width: 8),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "MYBAZZAR",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Lamana Dagang Untuk Semua",
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
            const Spacer(),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search + Button
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: "Cari",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  // const SizedBox(width: 8),
                  // Image.asset('assets/images/ic-filter.png')
                ],
              ),
            ),
            GapHeight.lg,

            // Judul
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Jualan Saya",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  GestureDetector(
                    onTap: () => Nav.to(TambahJualanPage()),
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: bazzarColor,
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Icon(CupertinoIcons.plus,color: Colors.white,size: 19,),
                          Text('Tambahkan Produk',style: TextStyle(color: Colors.white,fontSize: 12),)
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),

            // List Produk
            Consumer<ProviderMyBazzar>(
              builder: (context, value, child) {
                final products = value.productList?.data ?? [];
                // Filter by name
                final filteredProducts = products.where((item) =>
                    item.name.toLowerCase().contains(searchQuery)
                ).toList();

                return Expanded(
                  child: ListView.builder(
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final item = filteredProducts[index];
                      return GestureDetector(
                        onTap: () => Nav.to(DetailJualan(productId: item.id,)),
                        child: ProdukItem(
                          gambar: item.imageUrl,
                          nama: item.name,
                          harga: double.tryParse(item.price) ?? 0,
                          status: item.status == "ENABLE" ? "Aktif" : "Nyah-Aktif",
                          terjual: 1000,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


class ProdukItem extends StatelessWidget {
  final String gambar;
  final String nama;
  final double harga;
  final String status;
  final int terjual;

  const ProdukItem({
    Key? key,
    required this.gambar,
    required this.nama,
    required this.harga,
    required this.status,
    required this.terjual,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child:  Image.network(
              gambar,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  'assets/images/logo-pink.png',
                  fit: BoxFit.cover,
                    width: 60,
                    height: 60,
                );
              },
            ),
          ),
          const SizedBox(width: 12),

          // Info Produk
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nama produk + status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      nama,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      status,
                      style: TextStyle(
                        color: status == "Aktif" ? Colors.green : Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // Harga
                Text(
                  "RM${harga.toStringAsFixed(2)}",
                  style: const TextStyle(
                    color: Colors.orange,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),

                // Terjual
                Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    "$terjual Dijual",
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
