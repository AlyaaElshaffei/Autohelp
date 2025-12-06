import 'package:auto_help/Screens/chatpage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MessagesScreen extends StatelessWidget {
  final String type; // "customer" or "technician"

  const MessagesScreen({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser!.uid;

    // استعلام حسب الدور
    final chatQuery = FirebaseFirestore.instance
        .collection("chats")
        .where(
          type.toLowerCase() == "customer" ? "userId" : "technicianId",
          isEqualTo: currentUser,
        )
        .orderBy("lastTime", descending: true); // هيعرض آخر المحادثات أولاً

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Messages",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: chatQuery.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final chats = snapshot.data!.docs;

          if (chats.isEmpty) {
            return const Center(child: Text("No conversations yet"));
          }

          return ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              final chatDoc = chats[index];
              final chatData = chatDoc.data() as Map<String, dynamic>;

              // الطرف التاني
              final otherPersonId = type.toLowerCase() == "customer"
                  ? chatData["technicianId"]
                  : chatData["userId"];

              final collectionName = type.toLowerCase() == "customer"
                  ? "technicians"
                  : "customers";

              // جلب بيانات الطرف التاني
              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance
                    .collection(collectionName)
                    .doc(otherPersonId)
                    .get(),
                builder: (context, userSnap) {
                  if (!userSnap.hasData) {
                    return const ListTile(
                      title: Text("Loading..."),
                      subtitle: Text("Fetching user..."),
                    );
                  }

                  final userData =
                      userSnap.data!.data() as Map<String, dynamic>? ?? {};

                  // آخر رسالة ووقت
                  String lastMessage = chatData["lastMessage"] ?? "";
                  String lastTime = "";
                  if (chatData["lastTime"] != null) {
                    lastTime = TimeOfDay.fromDateTime(
                      chatData["lastTime"].toDate(),
                    ).format(context);
                  }

                  return ListTile(
                    leading: const CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage(
                        "assets/png_images/image 1.png",
                      ),
                    ),
                    title: Text(
                      userData["name"] ?? "Unknown",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      lastMessage,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    trailing: Text(
                      lastTime,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    onTap: () {
                      // إنشاء chatId ثابت للطرفين
                      List<String> ids = [currentUser, otherPersonId]..sort();
                      String chatId = "${ids[0]}_${ids[1]}";

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PrivateChatPage(
                            userId: type.toLowerCase() == "customer"
                                ? currentUser
                                : otherPersonId,
                            techId: type.toLowerCase() == "customer"
                                ? otherPersonId
                                : currentUser,
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
