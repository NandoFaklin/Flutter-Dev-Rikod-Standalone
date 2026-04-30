import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class ChatPage extends StatefulWidget {
  final String roomId;
  final String currentUserId;

  const ChatPage({
    super.key,
    required this.roomId,
    required this.currentUserId,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final roomRef =
    FirebaseFirestore.instance.collection('chats').doc(widget.roomId);

    final messagesRef = roomRef
        .collection("messages")
        .orderBy("timestamp", descending: false);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Butiran mesej"),
        backgroundColor: Colors.pinkAccent,
      ),

      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: messagesRef.snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs;

                // auto scroll
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (scrollController.hasClients) {
                    scrollController.jumpTo(
                        scrollController.position.maxScrollExtent);
                  }
                });

                // Mark message as READ if receiver opens page
                markMessagesAsRead(roomRef, docs);

                return ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(12),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final raw = docs[index].data() as Map<String, dynamic>;
                    final isMe = raw["senderId"] == widget.currentUserId;

                    final hasImage = raw.containsKey("imageUrl") && raw["imageUrl"] != null && raw["imageUrl"] != "";
                    final text = raw.containsKey("text") ? raw["text"] ?? "" : "";
                    final isRead = raw.containsKey("isRead") ? raw["isRead"] == true : false;

                    return Align(
                      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment:
                        isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                        children: [
                          // tampilkan gambar jika ada
                          if (hasImage)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  raw["imageUrl"],
                                  width: 150,
                                  height: 150,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                          // bubble teks
                          if (text.isNotEmpty)
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding:
                              const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                              decoration: BoxDecoration(
                                color: isMe ? Colors.lightBlue[200] : Colors.pink[200],
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                text,
                                style: const TextStyle(fontSize: 15),
                              ),
                            ),

                          // read receipt
                          if (isMe)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isRead ? Icons.done_all : Icons.done,
                                  size: 18,
                                  color: isRead ? Colors.blue : Colors.black45,
                                ),
                              ],
                            ),
                        ],
                      ),
                    );

                  },
                );
              },
            ),
          ),

          // ================== INPUT ===================
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Tulis pesanan anda....',
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.pinkAccent, width: 1.8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.pinkAccent, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                GestureDetector(
                  onTap: () {
                    sendMessage(roomRef);
                  },
                  child: const CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.pinkAccent,
                    child: Icon(Icons.send, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 Kirim pesan Firestore
  Future<void> sendMessage(DocumentReference roomRef) async {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    final message = {
      "senderId": widget.currentUserId,
      "text": text,
      "timestamp": FieldValue.serverTimestamp(),
      "isRead": false,
      "readAt": null,
    };

    await roomRef.collection("messages").add(message);

    await roomRef.update({
      "lastMessage": text,
      "lastTimestamp": FieldValue.serverTimestamp(),
    });

    messageController.clear();

    Future.delayed(const Duration(milliseconds: 150), () {
      if (scrollController.hasClients) {
        scrollController.jumpTo(scrollController.position.maxScrollExtent);
      }
    });
  }

  // 🔥 Tandai pesan lawan sebagai "READ"
  void markMessagesAsRead(
      DocumentReference roomRef, List<QueryDocumentSnapshot> docs) async {
    for (var doc in docs) {
      if (doc["senderId"] != widget.currentUserId && doc["isRead"] == false) {
        doc.reference.update({
          "isRead": true,
          "readAt": FieldValue.serverTimestamp(),
        });
      }
    }
  }
}

