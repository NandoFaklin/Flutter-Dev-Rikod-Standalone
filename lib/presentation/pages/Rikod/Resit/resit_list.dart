import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/Resit/resit_akhir.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import 'detail_product.dart';

class ResitPage extends StatefulWidget {
  const ResitPage({super.key});

  @override
  State<ResitPage> createState() => _ResitPageState();
}

class _ResitPageState extends State<ResitPage> {
  @override
  Widget build(BuildContext context) {
    final categories = [
      "Kategori 1",
      "Kategori 2",
      "i",
      "category",
      "yaya update",
      "baru lagi",
    ];

    final products = [
      {
        "name": "Product 2",
        "price": "RM1,000.00",
        "status": "Nyah - Aktif",
        "sold": 0,
        "isActive": false,
        "image": "assets/images/box.jpg", // bisa diganti dengan asset / network
      },
      {
        "name": "New Product",
        "price": "RM40.36",
        "status": "Aktif",
        "sold": 65,
        "isActive": true,
        "image": "assets/images/box.jpg",
      },
    ];
    double x = 350; // posisi awal FAB
    double y = 500;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Nav.back(),
        ),
        title: const Text(
          "Senarai Produk",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            icon:  Icon(Icons.remove_red_eye, color: primaryColor),
            onPressed: () {},
          )
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              // search
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Cari Produk",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              // kategori horizontal
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Column(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.orange[200],
                            child: Image.asset('assets/images/box.jpg'),
                          ),
                          Text(
                            categories[index],
                            style: const TextStyle(fontSize: 10),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 8),

              // grid produk
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 250,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,

                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return InkWell(
                      onTap: () {

                      },
                      child: InkWell(
                        onTap: () {
                          Nav.to(DetailProdukPage());
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // gambar
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(12),
                                    ),
                                    child: Image.asset(
                                      product["image"].toString() ?? "",
                                      height: 160,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                      bottom: 0,
                                      right: 0,
                                      left: 0,   // <-- penting biar full ke kiri
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.black.withOpacity(0.5), // hitam agak tembus pandang
                                          // opsional biar lebih halus
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Align(
                                            alignment: Alignment.centerRight,
                                            child: Text(
                                              product["price"].toString() ?? "",
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ))
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  product["name"].toString() ?? "",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w500, fontSize: 14),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [



                                    Text(
                                      product["status"].toString() ?? "",
                                      style: TextStyle(
                                        color: product["isActive"] == true
                                            ? Colors.green
                                            : Colors.red,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      "Dijual ${product["sold"]}",
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // tombol bawah
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "KEMBALI KE LAMAN UTAMA",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              )
            ],
          ),
          Positioned(
            left: x,
            top: y,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  x += details.delta.dx;
                  y += details.delta.dy;
                });
              },
              child: FloatingActionButton(
                backgroundColor: primaryColor,
                onPressed: () {
                    Nav.to(ResitAkhirPage(type: '',));
                },
                child: const Icon(CupertinoIcons.cart, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      // fab tambah produk
    );
  }
}
