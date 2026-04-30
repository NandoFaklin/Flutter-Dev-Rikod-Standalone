import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:flutter/material.dart';

import '../../presentation/pages/MyBazzar/jualan_saya.dart';
import '../../presentation/pages/MyBazzar/tetapan_perhubungan.dart';
import '../../presentation/pages/Rikod/Invoice/invoice.dart';
import 'custom_popup.dart';

class DrawerMyBazzar extends StatelessWidget {
  String namakedai;
  DrawerMyBazzar({super.key,required this.namakedai});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // HEADER
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFFFFC5D7)),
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
                    Image.asset('assets/images/logo-mybazzar.png',width: 120,)
                  ],
                ),
                Text(
                  namakedai,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                if(dataGlobal.userLocation!.district!.isNotEmpty || dataGlobal.userLocation!.province!.isNotEmpty == true)
                Text("${dataGlobal.userLocation?.district} , ${dataGlobal.userLocation?.province}",style: TextStyle(fontWeight: FontWeight.w400,fontSize: 12),)
              ],
            ),
          ),
          // MENU
          _DrawerItem(text: "Jualan Saya",onTap: () => Nav.to(JualanSayaPage()),),
          const Divider(height: 1),
           _DrawerItem(text: "Banner Jualan", onTap: () => CustomPopup.showComingSoon(context),),
          const Divider(height: 1),
           _DrawerItem(text: "Tetapan Pelanggan", onTap: () => CustomPopup.showComingSoon(context),),
          const Divider(height: 1),
           _DrawerItem(text: "Tetapan Perhubungan", onTap: () => Nav.to(TetapanPerhubungan()),),
          const Divider(height: 1),
          Spacer(),



          // MENU BAWAH
          const Divider(height: 1),
          ListTile(
            leading: Image.asset('assets/images/Logoutred.png'),
            title: const Text(
              "Kembali",
              style: TextStyle(color: Colors.pink, fontWeight: FontWeight.w500),
            ),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}

/// Drawer Item Biasa
class _DrawerItem extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const _DrawerItem({required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(text),
      onTap: onTap,

    );
  }
}

/// Drawer Item Expandable (Submenu)
class _ExpandableDrawerItem extends StatefulWidget {
  final String text;
  final List<Widget> children;

  const _ExpandableDrawerItem({
    Key? key,
    required this.text,
    required this.children,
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
          title: Text(widget.text),
          trailing: Icon(
            _expanded ? Icons.arrow_drop_up : Icons.arrow_drop_down,
          ),
          onTap: () {
            setState(() {
              _expanded = !_expanded;
            });
          },
        ),
        if (_expanded) Column(children: widget.children),
      ],
    );
  }
}
