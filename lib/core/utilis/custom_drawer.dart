import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:rikod_dev/presentation/pages/Auth/welcome_page.dart';
import 'package:rikod_dev/presentation/pages/Rikod/SenaraiProduct/senarai_product.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../presentation/pages/Rikod/Costumer/senarai_costumer.dart';
import '../../presentation/pages/Rikod/Invoice/invoice.dart';
import '../../presentation/pages/Rikod/Invoice/rikod_invoice.dart';
import '../../presentation/pages/Rikod/Resit/rikod_resit.dart';
import '../../presentation/pages/Rikod/SebutHarga/rikod_sebutharga.dart';
import '../../presentation/pages/Rikod/SenaraiProduct/senarai_dashboard.dart';
import '../../presentation/pages/Rikod/TatapanPembayaran/tetapan_pembayaran.dart';
import '../../presentation/pages/Rikod/TetapanPerniagaan/tetapan_perniagaan.dart';
import '../../presentation/pages/Rikod/TetapanRikod/tetapan_rikod.dart';
import '../../presentation/pages/Rikod/VoidSales/ListVoidSales.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // HEADER
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFFB2EBF2)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo aplikasi
                    CircleAvatar(
                      radius: 28,
                      child: Image.asset(
                        "assets/images/setting.png",
                        height: 55,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Nama aplikasi
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "RIKOD",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          "AplikasiPOS",
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  dataGlobal.profileData?.nameOfBusiness ?? "",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          // MENU
          _DrawerItem(icon: 'assets/images/file 1.png', text: "Tambah Invois",onTap: () {
            Nav.to(InvoisPage());
          },),
          _ExpandableDrawerItem(
            text: "Rekod PDF",
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: ListTile(
                  title: const Text("Invois"),
                  onTap: () => Nav.to(RekodInvoice(category: 'INVOICE',)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: ListTile(
                  title: const Text("Resit"),
                  onTap: () => Nav.to(RekodInvoice(category: 'COMPLETED',)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: ListTile(
                  title: const Text("Sebut Harga"),
                  onTap: () => Nav.to(RekodInvoice(category: 'QUOTATION',)),
                ),
              ),
            ],
          ), // Expandable menu
          _ExpandableDrawerItem(
            ontap: () => Nav.to(SenaraiDashboard()),
            text: "Tetapan Jualan",
            children: [
            ],
          ),
          _ExpandableDrawerItem(
            ontap: () {
              Nav.to(SenaraiCostumer());
            },
            text: "Tetapan Pelanggan",
            children: [
            ],
          ),
          _ExpandableDrawerItem(
            ontap: () => Nav.to(TetapanPembayaran()),
            text: "Tetapan Pembayaran",
            children: [
            ],
          ),
          _ExpandableDrawerItem(
            ontap: () => Nav.to(TetapanRikod()),
            text: "Tetapan Rikod",
            children: [
            ],
          ),
          _ExpandableDrawerItem(
            ontap: () => Nav.to(TetapanPerniaagan()),
            text: "Tetapan Perniagaan",
            children: [
            ],
          ),
          _ExpandableDrawerItem(
            textColor: Colors.red,
            ontap: () => Nav.to(InvoidSalesPage()),
            text: "Jualan Terbatal",
            children: [
            ],
          ),

          Spacer(),



          // MENU BAWAH
          const Divider(height: 1),
          ListTile(
            leading: Image.asset('assets/images/Logoutred.png'),
            title: const Text(
              "LogOut",
              style: TextStyle(color: Colors.pink, fontWeight: FontWeight.w500),
            ),
            onTap: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear(); // 🔥 hapus semua data

              Nav.toAll(WelcomePage());
            },

          ),
        ],
      ),
    );
  }
}

/// Drawer Item Biasa
class _DrawerItem extends StatelessWidget {
  final String icon;
  final String text;
  final VoidCallback? onTap;

  const _DrawerItem({required this.icon, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset(icon, color: Colors.black87),
      title: Text(text),
      onTap: onTap,
    );
  }
}

/// Drawer Item Expandable (Submenu)
class _ExpandableDrawerItem extends StatefulWidget {
  final String text;
  final List<Widget> children;
  final VoidCallback? ontap;
  final Color? textColor;

  const _ExpandableDrawerItem({
    Key? key,
    required this.text,
    required this.children,
     this.ontap, this.textColor,
  }) : super(key: key);

  @override
  State<_ExpandableDrawerItem> createState() => _ExpandableDrawerItemState();
}

class _ExpandableDrawerItemState extends State<_ExpandableDrawerItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: Text(widget.text,style: TextStyle(color: widget.textColor ?? Colors.black),),
          trailing: Icon(
            _expanded ? Icons.arrow_drop_up : Icons.arrow_drop_down,
          ),
          onTap: () {
            widget.ontap == null ? setState(() {
              _expanded = !_expanded;
            }) : widget.ontap!();

          },
        ),
        if (_expanded) Column(children: widget.children),
      ],
    );
  }
}
