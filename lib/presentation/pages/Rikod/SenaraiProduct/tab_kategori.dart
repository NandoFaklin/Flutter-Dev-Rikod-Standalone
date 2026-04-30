import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/core/utilis/placeholder_rikod.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/add_category.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/detail_kategory.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/core/constants/app_color.dart';

import '../../../../data/provider/provider_product_category.dart';

class TabKategori extends StatelessWidget {
  const TabKategori({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderProductCategory>(context, listen: false);
    if (provider.getCategoryResponse == null && !provider.isLoadingGetCategory) {
      provider.getCategories(context);
    }

    return Consumer<ProviderProductCategory>(
      builder: (context, provider, child) {
        final categories = provider.getCategoryResponse?.data?.data ?? [];

        return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Nav.to(AddCategoryScreen());
            },
            backgroundColor: primaryColor,
            child: const Icon(Icons.add, color: Colors.white),
          ),
          body: RefreshIndicator(
            onRefresh: () async {
              await provider.getCategories(context); // Memanggil ulang API
            },
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                // Search and Filter Section
                _buildSearchFilter(),
                const SizedBox(height: 24),

                // Category List Section
                const Text(
                  'Semua Kategori',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // Loading indicator
                if (provider.isLoadingGetCategory)
                  const Center(child: CircularProgressIndicator()),

                // Build category items dynamically
                ...categories.map(
                      (category) => InkWell(
                        onTap: () => Nav.to(DetailCategory(currentProduct: category)),
                        child: _buildCategoryItem(
                                          context,
                                          category.kategoriName,
                                          category.isActive == "YES" ? "Aktif" : "Nyah-Aktif",
                                          category.kategoriImage
                                        ),
                      ),

                ),
                if (provider.getCategoryResponse  == null)
                  const PlaceholderRikod(place: 'kategori'),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSearchFilter() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Cari',
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[200],
              contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.black12),
              ),
            ),
          ),
        ),
        // const SizedBox(width: 12),
        // Container(
        //   decoration: BoxDecoration(
        //     border: Border.all(color: primaryColor),
        //     borderRadius: BorderRadius.circular(8),
        //   ),
        //   child: IconButton(
        //     onPressed: () {},
        //     icon: const Icon(Icons.filter_list),
        //     color: primaryColor,
        //   ),
        // ),
      ],
    );
  }

  Widget _buildCategoryItem(BuildContext context, String name, String status,String categoryImageUrl) {
    final statusColor = status == 'Aktif' ? Colors.green : Colors.red;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Image.asset('assets/images/logoapp.png', fit: BoxFit.cover,
              width: 80,
              height: 80,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
