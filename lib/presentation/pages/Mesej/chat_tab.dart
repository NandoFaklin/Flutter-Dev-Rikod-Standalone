import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../../core/utilis/nav_utils.dart';
import '../../../core/utilis/no_data.dart';
import '../../../data/data_source/data_global.dart';
import '../MyBazzar/chat_page.dart';


class ChatTab extends StatelessWidget {
  ChatTab({super.key});

  final String currentUserId = dataGlobal.profileData?.idMybazzar.toString() ?? "";

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection("chats")
          .where("participants", arrayContains: currentUserId)
          .orderBy("lastTimestamp", descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final rooms = snapshot.data!.docs;

        if (rooms.isEmpty) return NoData();

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: rooms.length,
          itemBuilder: (context, index) {
            final data = rooms[index].data() as Map<String, dynamic>;

            final roomId = rooms[index].id;
            final image = data["productImage"] ?? "";
            final title = data["productName"] ?? "";
            final lastMessage = data["lastMessage"] ?? "";
            final timestamp = data["lastTimestamp"] as Timestamp?;

            return GestureDetector(
              onTap: () {
                Nav.to(ChatPage(
                  roomId: roomId,
                  currentUserId: currentUserId,
                ));
              },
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
                      backgroundImage: image.isNotEmpty
                          ? NetworkImage(image)
                          : const AssetImage("assets/images/default.png")
                      as ImageProvider,
                      radius: 24,
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 4),
                          Text(
                            lastMessage,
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
                          timestamp != null
                              ? timestamp.toDate().toString().substring(0, 10)
                              : "",
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54),
                        ),
                        const SizedBox(height: 6),

                        /// 🔥 BADGE UNREAD – real-time cek pesan yg BELUM dibaca
                        StreamBuilder<QuerySnapshot>(
                          stream: FirebaseFirestore.instance
                              .collection("chats")
                              .doc(roomId)
                              .collection("messages")
                              .where("isRead", isEqualTo: false)
                              .where("senderId", isNotEqualTo: currentUserId)
                              .snapshots(),
                          builder: (context, unreadSnap) {
                            if (!unreadSnap.hasData) return const SizedBox();

                            final unread = unreadSnap.data!.docs.length;

                            // tidak ada unread → tampilkan centang
                            if (unread == 0) {
                              return const Icon(Icons.done_all,
                                  size: 18, color: Colors.green);
                            }

                            // ada unread → tampilkan badge merah
                            return CircleAvatar(
                              radius: 10,
                              backgroundColor: Colors.red,
                              child: Text(
                                unread.toString(),
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12),
                              ),
                            );
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );

  }
}
