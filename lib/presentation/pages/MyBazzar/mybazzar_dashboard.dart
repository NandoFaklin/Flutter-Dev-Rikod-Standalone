import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/network/base_url.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Home/costum_button_nav.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../core/utilis/drawe_mybazzar.dart';
import '../../../data/provider/provider_mybazzar.dart';
import 'detail_product.dart';

class MyBazzarDashboard extends StatefulWidget {
  const MyBazzarDashboard({super.key});

  @override
  State<MyBazzarDashboard> createState() => _MyBazzarDashboardState();
}

class _MyBazzarDashboardState extends State<MyBazzarDashboard> {
  final PageController _controller = PageController();


  String selectedCategory = "Semua";
  int? selectedCategoryId;
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = context.read<ProviderMyBazzar>();
      provider.getCategoryList(context);
      provider.getBusiness(context);
      provider.fetchUserLocation();
      provider.getProductList(context,true);
      provider.getBanners(context);

    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderMyBazzar>();

    // 🔹 Filter produk berdasarkan nama & kategori
    final filteredProducts = provider.productList?.data
        ?.where((item) {
      final matchesCategory = selectedCategoryId == null ||
          item.idCategory == selectedCategoryId;
      final matchesSearch = item.name
          ?.toLowerCase()
          .contains(searchQuery.toLowerCase()) ??
          false;
      return matchesCategory && matchesSearch;
    })
        .toList() ??
        [];

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(
          MediaQuery.of(context).size.height * 0.09,
        ),
        child: SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                InkWell(
                  onTap: () => Nav.toAll(CustomNavBarDemo()),
                  child: const Icon(Icons.arrow_back_rounded, size: 28),
                ),
                const SizedBox(width: 10),
                Image.asset(
                  "assets/images/logo-mybazzar.png",
                  height: MediaQuery.of(context).size.height * 0.05,
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'MYBZAR',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: MediaQuery.of(context).size.width * 0.04,
                      ),
                    ),
                    Text(
                      'Laman dagang untuk semua',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: MediaQuery.of(context).size.width * 0.025,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Builder(
                  builder: (context) => InkWell(
                    onTap: () => Scaffold.of(context).openEndDrawer(),
                    child: Image.asset(
                      "assets/images/setting.png",
                      height: MediaQuery.of(context).size.height * 0.04,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      backgroundColor: Colors.white,
      endDrawer: DrawerMyBazzar(namakedai: (provider.businessData?.data.isNotEmpty == true)
          ? provider.businessData!.data.first.nameBusiness
          : ""
        ,),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await provider.getCategoryList(context);
            await provider.getProductList(context,true);
          },
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GapHeight.md,
                  _buildSearchFilter(),
                  GapHeight.md,
              
                  // 🔹 Category Dynamic dari Provider + “Semua”
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      children: [
                        _buildCategoryChip("Semua", null), // default
                        ...(provider.categoryList?.data ?? [])
                            .map((cat) => _buildCategoryChip(cat.name ?? "-", cat.id))
                            .toList(),
                      ],
                    ),
                  ),
              
                  GapHeight.md,
                  // 🔹 Banner Slider
                  SizedBox(
                    height: 170,
                    child: provider.isLoadingBanner
                        ? Center(child: CircularProgressIndicator())
                        : (provider.bannersResponse?.data?.isEmpty ?? true)
                        ? Center(child: Text("Tiada banner aktif"))
                        : PageView.builder(
                      controller: _controller,
                      itemCount: provider.bannersResponse!.data!.length,
                      itemBuilder: (context, index) {
                        final banners = provider.bannersResponse!.data!.reversed.toList();
                        final banner = banners[index];

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            Api.baseUrl3+banner.image ?? "",
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                Image.asset("assets/images/logo-pink.png"),
                          ),
                        );
                      },
                    ),
                  ),
              
                  GapHeight.md,
              
              // 🔹 Indicator Dinamis
                  if (!(provider.bannersResponse?.data?.isEmpty ?? true))
                    Center(
                      child: SmoothPageIndicator(
                        controller: _controller,
                        count: provider.bannersResponse!.data!.length,
                        effect: WormEffect(
                          dotHeight: 10,
                          dotWidth: 10,
                          activeDotColor: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  GapHeight.md,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Produk Terkini',
                        style:
                        TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        'Promosi Produk Anda',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
              
                  // 🔹 Grid Produk Dynamic
                  provider.isLoadingProductList
                      ? const Center(child: CircularProgressIndicator())
                      : filteredProducts.isEmpty
                      ? const Center(child: Text("Produk tidak ditemukan."))
                      : GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.8,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      mainAxisExtent: 260,
                    ),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final item = filteredProducts[index];
                      return _buildProductCardFromApi(item);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String title, int? id) {
    final isSelected = selectedCategoryId == id && selectedCategory == title;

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
            selectedCategoryId = id; // null artinya semua kategori
          });
        },
      ),
    );
  }

  Widget _buildProductCardFromApi(dynamic item) {

    return GestureDetector(
      onTap: () {
        Nav.to(ProdukDetailPage(productId: item.id,IdOwner: item.idOwner,));
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(20)),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(20)),
                      child: Stack(
                        children: [
                          // Gambar
                          Image.network(
                            item.imageUrl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                'assets/images/logo-pink.png',
                                fit: BoxFit.cover,
                                width: double.infinity,
                              );
                            },
                          ),


                          // Overlay harga
                          Positioned(
                            bottom: 0,
                            right: 0,
                            left: 0,
                            child: Container(
                              color: Colors.black.withOpacity(0.5),
                              padding: const EdgeInsets.all(12),
                              child: Align(
                                alignment: Alignment.bottomLeft,
                                child: Text(
                                  "RM${item.price}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontSize: 18,
                                    shadows: [
                                      Shadow(
                                        offset: Offset(1, 1),
                                        blurRadius: 3,
                                        color: Colors.black54,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "RM${item.price}",
                            style: TextStyle(color: Colors.green, fontSize: 12),
                          ),
                          Text(
                            "0 Dijual",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }





  Widget _buildSearchFilter() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Cari produk...',
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[200],
              contentPadding:
              const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.black12),
              ),
            ),
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),
        ),
      ],
    );
  }
}

