import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/global_loading.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:rikod_dev/data/model/rikod/req_cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/utilis/checkout_button.dart';
import '../../../core/utilis/custom_drawer.dart';
import '../../../core/utilis/placeholder_rikod.dart';
import '../../../core/utilis/welcome_popup.dart';
import '../../../data/model/rikod/res_product.dart';
import '../../../data/provider/provider_rikod.dart';
import '../Home/costum_button_nav.dart';
import 'Renewal/renewal_dashboard.dart';
import 'Resit/cart_resit.dart';
import 'SebutHarga/cart.dart';

class RekodDashboard extends StatefulWidget {
  const RekodDashboard({super.key});

  @override
  State<RekodDashboard> createState() => _RekodDashboardState();
}

class _RekodDashboardState extends State<RekodDashboard> {
  String selectedCategory = "Semua";
  String searchQuery = "";
  final TextEditingController searchController = TextEditingController();


  @override
  void initState() {
    super.initState();
    _cekVerify();
    Future.microtask(() {
      final provider = context.read<ProviderRikod>();
      _checkNewGoogleRegister();
      provider.getCategory(context).then((_) {
        if (provider.categoryResponse?.data != null && provider.categoryResponse!.data!.data.isNotEmpty) {
          setState(() {
            selectedCategory = "Semua"; // default = semua
          });
        }
      });
      provider.getProduct(context);
    });
  }

  Future<void> _checkNewGoogleRegister() async {
    final prefs = await SharedPreferences.getInstance();
    final isNew = prefs.getBool('is_new_google_register') ?? false;

    if (isNew) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => WelcomePopup(
            onConfirm: () {
             Nav.back();
              // bisa lanjut ke halaman utama atau tindakan lain
            },
          ),
        );
      });

      // ❗ HAPUS FLAG → popup cuma 1x
      await prefs.remove('is_new_google_register');
    }
  }

  Future<void> _cekVerify() async {
    final provider = Provider.of<ProviderRikod>(context, listen: false);
    await provider.fetchCheckRikod(context);

    final res = provider.checkResponse;

    if (res != null && res.data?.renewSubscribe == true) {
      // tampilkan popup
      Nav.toAll(RenewalRikod());
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderRikod>();
    bool loading = provider.isLoadingProduct && provider.isLoadingCategory;
    final products = provider.productResponse?.data ?? [];
    final categories = provider.categoryResponse?.data?.data ?? [];

    int totalItems = products.fold(0, (sum, item) => sum + (item.count ?? 0));
    double totalPrice = products.fold(
      0.0,
          (sum, item) =>
      sum + ((item.count ?? 0) *
          (double.tryParse(item.productPrice ?? "0") ?? 0)),
    );
    List<Product> filteredProducts = provider.productResponse?.data.where((product) {
      final matchCategory = selectedCategory == "Semua" ||
          product.kategoriName?.toLowerCase() == selectedCategory.toLowerCase();

      final matchSearch = product.productName!.toLowerCase().contains(searchQuery);

      return matchCategory && matchSearch;
    }).toList() ?? [];


    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: const CustomDrawer(),
      body: SafeArea(
        child: loading ? GlobalLoading() : Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Custom AppBar
              Container(
                height: 70,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xffb07dd7), const Color(0xff77378f)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(width: 10),
                    Image.asset("assets/images/ic rekod.png", height: 40),
                    Spacer(),
                    Builder(
                      builder: (context) =>
                          InkWell(
                            onTap: () {
                              Scaffold.of(context).openEndDrawer();
                            },
                            child: Image.asset(
                              "assets/images/setting.png",
                              height: 40,
                            ),
                          ),
                    )

                  ],
                ),
              ),

              // 🔹 Search Bar
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  controller: searchController,
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value.toLowerCase();
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Cari produk...",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    fillColor: Colors.grey[200],
                    filled: true,
                  ),
                ),
              ),

              if(provider.categoryResponse != null || provider.productResponse != null)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    // Tambahkan kategori "Semua" di awal
                    _buildCategoryChip("Semua"),
                    // Selanjutnya tampilkan kategori dari API
                    ...categories.map((cat) {
                      final name = cat.kategoriName ?? "";
                      return _buildCategoryChip(name);
                    }).toList(),
                  ],
                ),
              ),


              // const SizedBox(height: 10),
              if (provider.categoryResponse == null || provider.productResponse  == null)
                const Center(child: PlaceholderRikod(place: 'home')),

              // 🔹 Grid Produk
              // 🔹 Grid Produk
              if(provider.categoryResponse != null && provider.productResponse != null)
              Expanded(
                child: provider.isLoadingProduct
                    ? const Center(child: CircularProgressIndicator())
                    : () {
                  final allProducts = provider.productResponse?.data ?? [];

                  // Filter produk berdasarkan kategori + search
                  final filteredProducts = allProducts.where((product) {
                    final matchCategory = selectedCategory == "Semua" ||
                        product.kategoriName?.toLowerCase() == selectedCategory.toLowerCase();

                    final matchSearch = product.productName!
                        .toLowerCase()
                        .contains(searchQuery);

                    return matchCategory && matchSearch;
                  }).toList();

                  if (filteredProducts.isEmpty) {
                    return PlaceholderRikod(place: 'product');
                  }

                  final crossAxisCount = MediaQuery.of(context).size.width > 600 ? 3 : 2;

                  return GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount, // pakai variabel dinamis
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      // mainAxisExtent: 260, // bisa dihapus agar lebih responsive
                    ),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final item = filteredProducts[index];
                      return _buildProductCard(item, provider);
                    },
                  );

                }(),
              ),



            ],
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        top: false,
        child: CheckoutBottomBar(
          itemCount: totalItems,
          totalPrice: totalPrice,
          onCheckout: () => _showCustomDialog(context),
        ),
      ),
    );
  }

  void _showCustomDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🔹 Icon + Title
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                Row(
                  children: [
                    Image.asset("assets/images/shp ic.png", height: 40),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        "Apakah yang anda ingin jana?",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // 🔹 Pilihan Resit
                GestureDetector(
                  onTap: () {
                    Nav.to(CartResitPage(type: 'resit',));
                  },
                  child: Container(
                    width: 190,
                    height: 150,
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(width: 1.5),
                    ),
                    child: Image.asset('assets/images/resit.png'),
                  ),
                ),

                // 🔹 Pilihan Sebutharga
                GestureDetector(
                  onTap: () {
                    Nav.to(CartResitPage(type: 'sebutharga',));
                    // aksi kalau pilih Sebutharga
                  },
                  child: Container(
                    width: 190,
                    height: 150,
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(width: 1.5, color: primaryColor),
                    ),
                    child: Image.asset('assets/images/sebutharga.png',color: primaryColor,),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategoryChip(String title) {
    final isSelected = selectedCategory == title;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(title),
        showCheckmark: false,
        selected: isSelected,
        selectedColor: primaryColor,
        backgroundColor: Colors.grey[200]!,
        side: BorderSide(color: primaryColor, width: 1.5),
        labelStyle: TextStyle(color: isSelected ? Colors.white : primaryColor),
        onSelected: (_) {
          setState(() {
            selectedCategory = title;
          });
        },
      ),
    );
  }
// 🔹 Card Produk (UI tetap sama)
  Widget _buildProductCard(Product product, ProviderRikod provider) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth; // width dari Grid cell
        final imageHeight = cardWidth * 1.0; // ratio tinggi = lebar (bisa disesuaikan)
        final priceFontSize = cardWidth * 0.1; // ukuran font dinamis
        final nameFontSize = cardWidth * 0.08;

        return GestureDetector(
          onTap: () {
            setState(() {
              product.count = (product.count ?? 0) + 1;
              provider.addToCart(
                CartItem(
                  id: product.idProduct.toString(),
                  name: product.productName ?? "",
                  imageUrl: product.productImageUrl ?? "",
                  price: double.tryParse(product.productPrice ?? "") ?? 0,
                  count: product.count ?? 1,
                ),
              );
            });
          },
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: imageHeight,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(Radius.circular(20)),
                        border: Border.all(color: primaryColor, width: 2),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(Radius.circular(20)),
                        child: Stack(
                          children: [
                            Image.asset('assets/images/3d_delivery_box_parcel.jpg', fit: BoxFit.cover),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                color: Colors.black.withOpacity(0.5),
                                padding: EdgeInsets.all(cardWidth * 0.04),
                                child: Text(
                                  "RM${product.productPrice ?? "0"}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontSize: priceFontSize,
                                    shadows: const [
                                      Shadow(offset: Offset(1, 1), blurRadius: 3, color: Colors.black54)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(cardWidth * 0.03),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.productName ?? "-", style: TextStyle(fontSize: nameFontSize),maxLines: 1,),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "RM${product.productPrice ?? "0"}",
                                style: TextStyle(color: Colors.green, fontSize: priceFontSize * 0.7,fontWeight: FontWeight.w500),
                              ),
                              Text(
                                "${product.productSold ?? "0"} terjual",
                                style: TextStyle(color: Colors.grey, fontSize: priceFontSize * 0.7,fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Badge jumlah
                if ((product.count ?? 0) > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove_circle, color: primaryColor, size: cardWidth * 0.15),
                          onPressed: () {
                            setState(() {
                              if ((product.count ?? 0) > 0) product.count = (product.count ?? 0) - 1;
                              provider.addToCart(
                                CartItem(
                                  id: product.idProduct.toString(),
                                  name: product.productName ?? "",
                                  imageUrl: product.productImageUrl ?? "",
                                  price: double.tryParse(product.productPrice ?? "") ?? 0,
                                  count: product.count ?? 1,
                                ),
                              );
                            });
                          },
                        ),
                        CircleAvatar(
                          radius: cardWidth * 0.08,
                          backgroundColor: primaryColor,
                          child: Text(
                            "${product.count}",
                            style: TextStyle(color: Colors.white, fontSize: cardWidth * 0.06),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

//   Widget _buildProductCard(Product product, ProviderRikod provider) {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           product.count = (product.count ?? 0) + 1;
//           // Simpan atau update ke cart lokal
//           provider.addToCart(CartItem(
//             id: product.idProduct.toString()  ?? "",
//             name: product.productName ?? "",
//             imageUrl: product.productImageUrl ?? "",
//             price: double.tryParse(product.productPrice ?? "") ?? 0,
//             count: product.count ?? 1,
//           ));
//         });
//       },
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         child: Stack(
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: Container(
//                     decoration: BoxDecoration(
//                       borderRadius: const BorderRadius.all(Radius.circular(20)),
//                       border: Border.all(color: primaryColor, width: 2),
//                     ),
//                     child: ClipRRect(
//                       borderRadius: const BorderRadius.all(Radius.circular(20)),
//                       child: Stack(
//                         children: [
//                           // Gambar
//                           Image.network(
//                             product.productImageUrl ?? "",
//                             fit: BoxFit.cover,
//                             width: double.infinity,
//                             errorBuilder: (_, __, ___) =>
//                                 Image.asset('assets/images/3d_delivery_box_parcel.jpg'),
//                           ),
//                           // Overlay harga
//                           Positioned(
//                             bottom: 0,
//                             right: 0,
//                             left: 0,
//                             child: Container(
//                               color: Colors.black.withOpacity(0.5),
//                               padding: const EdgeInsets.all(12),
//                               child: Align(
//                                 alignment: Alignment.bottomLeft,
//                                 child: Text(
//                                   "RM${product.productPrice ?? "0"}",
//                                   style: const TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.white,
//                                     fontSize: 18,
//                                     shadows: [
//                                       Shadow(
//                                         offset: Offset(1, 1),
//                                         blurRadius: 3,
//                                         color: Colors.black54,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(product.productName ?? "-"),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             "RM${product.productPrice ?? "0"}",
//                             style: TextStyle(color: Colors.green, fontSize: 12),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//
//             // 🔹 Badge jumlah
//             if ((product.count ?? 0) > 0)
//               Positioned(
//                 right: 8,
//                 top: 8,
//                 child: Row(
//                   children: [
//                     IconButton(
//                       icon: Icon(Icons.remove_circle, color: primaryColor),
//                       onPressed: () {
//                         setState(() {
//                           if ((product.count ?? 0) > 0) product.count = (product.count ?? 0) - 1;
//
//                           // Update cart
//                           provider.addToCart(CartItem(
//                             id: product.idProduct.toString() ?? "",
//                             name: product.productName ?? "",
//                             imageUrl: product.productImageUrl ?? "",
//                             price: double.tryParse(product.productPrice ?? "") ?? 0,
//                             count: product.count ?? 1,
//                           ));
//
//                         });
//                       },
//                     ),
//                     CircleAvatar(
//                       radius: 12,
//                       backgroundColor: primaryColor,
//                       child: Text(
//                         "${product.count}",
//                         style: const TextStyle(color: Colors.white, fontSize: 12),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }


}
