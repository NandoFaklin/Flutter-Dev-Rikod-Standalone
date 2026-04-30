import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/provider/provider_customer.dart';
import 'detail_consumer.dart';
import 'form_costumer.dart';

class SenaraiCostumer extends StatefulWidget {
  const SenaraiCostumer({super.key});

  @override
  State<SenaraiCostumer> createState() => _SenaraiCostumerState();
}

class _SenaraiCostumerState extends State<SenaraiCostumer> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  String _keyword = '';

  @override
  void initState() {
    super.initState();

    final provider =
    Provider.of<ProviderCustomer>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.getCustomers(context);
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        provider.getCustomers(context, loadMore: true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Senarai Pelanggan"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Nav.back();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search Bar
            TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _keyword = value.toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: "Cari nama pelanggan",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _keyword.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _keyword = '');
                  },
                )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            const SizedBox(height: 16),
            const Text(
              "Semua Pelanggan",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // 📋 Customer List
            Expanded(
              child: Consumer<ProviderCustomer>(
                builder: (context, provider, _) {
                  if (provider.isLoadingGet && provider.customers.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // 🔍 Filter by nama
                  final customers = provider.customers.where((c) {
                    return c.customerName
                        .toLowerCase()
                        .contains(_keyword);
                  }).toList();

                  if (customers.isEmpty) {
                    return const Center(child: Text("Pelanggan tidak ditemukan"));
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      await provider.getCustomers(
                        context,
                        refresh: true, // ⬅️ nanti kita pakai di provider
                      );
                    },
                    child: ListView.separated(
                      controller: _scrollController,
                      itemCount: customers.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final customer = customers[index];
                        return ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Colors.yellow,
                            child: Icon(Icons.person, color: Colors.black),
                          ),
                          title: Text(customer.customerName),
                          subtitle: Text(customer.customerTelp),
                          onTap: () {
                            Nav.to(
                              DetailCostumer(
                                idCustomer: customer.idCustomer,
                                nama: customer.customerName,
                                noHp: customer.customerTelp,
                                email: customer.customerEmail,
                                alamat: customer.customerAddress,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ),

          ],
        ),
      ),

      // ➕ Floating Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Nav.to(FormCostumer());
        },
        backgroundColor: primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
