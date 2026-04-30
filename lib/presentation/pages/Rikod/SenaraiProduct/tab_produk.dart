import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/add_product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/core/constants/app_color.dart';
import '../../../../core/utilis/nav_utils.dart';
import '../../../../core/utilis/placeholder_rikod.dart';
import '../../../../data/model/rikod/res_get_list_product.dart';
import '../../../../data/provider/provider_product_category.dart';
import 'detail_senarai.dart';

class TabProduk extends StatefulWidget {
  const TabProduk({super.key});

  @override
  State<TabProduk> createState() => _TabProdukState();
}

class _TabProdukState extends State<TabProduk> {
  final TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderProductCategory>(
      context,
      listen: false,
    );
    if (provider.getProductResponse == null && !provider.isLoadingGetProduct) {
      provider.getProducts(context);
    }

    return Consumer<ProviderProductCategory>(
      builder: (context, provider, child) {
        final allProducts = provider.getProductResponse?.data ?? [];

        // Filter produk berdasarkan search query
        final filteredProducts = allProducts.where((product) {
          final name = product.productName?.toLowerCase() ?? "";
          return name.contains(searchQuery.toLowerCase());
        }).toList();

        return Scaffold(
          body: RefreshIndicator(
            onRefresh: () async {
              await provider.getProducts(context); // Memanggil ulang API
            },
            child: ListView(
              children: [
                // Search Bar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  child: TextField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Cari produk...',
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      filled: true,
                      fillColor: Colors.grey[200],
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Colors.black12),
                      ),
                    ),
                  ),
                ),

                // Filter info
                // Container(
                //   color: psqColor,
                //   padding: const EdgeInsets.all(20),
                //   child: _buildFilterInfo(),
                // ),
                const SizedBox(height: 24),

                // Product list
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: const Text(
                    'Semua Produk',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),

                if (provider.isLoadingGetProduct)
                  const Center(child: CircularProgressIndicator()),

                // List filtered products
                ...filteredProducts.map(
                  (product) => _buildProductItem(context, product),
                ),

                if (filteredProducts.isEmpty)
                  const PlaceholderRikod(place: 'product'),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Nav.to(AddProductScreen());
            },
            backgroundColor: primaryColor,
            child: const Icon(Icons.add, color: Colors.white),
          ),
        );
      },
    );
  }

  Widget _buildFilterInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('0 Filter aktif', style: TextStyle(color: Colors.grey[600])),
        Row(
          children: [
            Text(
              'Diurutkan berdasar: ',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const Text(
              'Paling Baru',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProductItem(BuildContext context, Product product) {
    final title = product.productName ?? "";
    final price = 'RM${product.productPrice}';
    final status = product.isActive == "YES" ? "Aktif" : "Nyah-Aktif";
    final sold = '${product.productSold} Dijual';

    Color statusColor = status == 'Aktif'
        ? Colors.green
        : status == 'Nyah-Aktif'
        ? Colors.red
        : Colors.grey;

    return GestureDetector(
      onTap: () => Nav.to(DetailSenarai(currentProduct: product)),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8.0, left: 16, right: 16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/logoapp.png', fit: BoxFit.cover,
                  width: 80,
                  height: 80,
                ),

                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        price,
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Text(sold, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
