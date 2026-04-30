import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/core/utilis/no_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/utilis/custom_popup.dart';
import '../../../data/provider/provider_mesej_notifikasi.dart';
import 'chat_tab.dart';
import 'detail_mesej.dart';

class MesejPage extends StatefulWidget {
  const MesejPage({super.key});

  @override
  State<MesejPage> createState() => _MesejPageState();
}

class _MesejPageState extends State<MesejPage>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ProviderMesejNotifikasi>().getMesejList(context);
    });

    _tabController = TabController(length: 2, vsync: this);

    _tabController.addListener(() {
      // index 1 = Tab Chat
      if (_tabController.index == 1 &&
          _tabController.indexIsChanging) {

        // balik ke tab Notifikasi
        _tabController.index = 0;

        // popup coming soon
        CustomPopup.showComingSoon(context);
      }
    });
  }
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    final mesejProvider = context.watch<ProviderMesejNotifikasi>();
    final mesejList = mesejProvider.mesejList;
    final isLoading = mesejProvider.isLoadingMesej;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text("Mesej", style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            color: primaryColor,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const CircleAvatar(
                  backgroundImage: AssetImage("assets/images/icok bazzar.png"),
                  radius: 24,
                ),
                GapWidth.md,
                const CircleAvatar(
                  backgroundImage: AssetImage("assets/images/icon ppk.png"),
                  radius: 24,
                ),
                GapWidth.md,
                const CircleAvatar(
                  backgroundImage: AssetImage("assets/images/Icon rikod.png"),
                  radius: 24,
                ),
              ],
            ),
          ),
          Container(
            color: Colors.white,
            child:  TabBar(
              controller: _tabController, // ✅ TAMBAHKAN INI
              labelColor: primaryColor,
              unselectedLabelColor: Colors.black54,
              indicatorColor: primaryColor,
              tabs: [
                Tab(text: "Notifikasi"),
                Tab(text: "Chat"),
              ],
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : TabBarView(
              controller: _tabController,
              children: [
                _buildMessageList(context, mesejList),
                ChatTab()
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildMessageList(
      BuildContext context, List mesejList) {
    if (mesejList.isEmpty) {
      return const NoData();
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: mesejList.length,
      itemBuilder: (context, index) {
        final msg = mesejList[index];
        return GestureDetector(
          onTap: () => Nav.to(
            DetailMesej(
              image: msg.media,
              title: msg.title,
              content: msg.body,
              subtitle: msg.type,
              date: msg.createdAt.toString().substring(0, 10),
            ),
          ),
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(msg.media),
                  radius: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(msg.title,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(
                        msg.body,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      msg.createdAt.toString().substring(0, 10),
                      style: const TextStyle(
                          fontSize: 12, color: Colors.black54),
                    ),
                    const SizedBox(height: 6),
                    msg.isRead == "0"
                        ? CircleAvatar(
                      backgroundColor: primaryColor,
                      radius: 10,
                      child: const Icon(Icons.mark_email_unread,
                          size: 12, color: Colors.white),
                    )
                        : const Icon(Icons.check,
                        color: Colors.green, size: 18),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
