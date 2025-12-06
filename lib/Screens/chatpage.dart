import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/componants/chatbubble.dart';
import 'package:auto_help/models/chatmodel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class PrivateChatPage extends StatelessWidget {
  final String userId;
  final String techId;

  PrivateChatPage({super.key, required this.userId, required this.techId});

  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    String chatId = "${userId}_$techId";
    final width = MediaQuery.of(context).size.width;

    CollectionReference messagesRef = FirebaseFirestore.instance
        .collection("chats")
        .doc(chatId)
        .collection("messages");

    return Scaffold(
      appBar: AppBar(
        backgroundColor: b500,
        title: Center(
          child: Text(
            "Chat With Technician",
            style: TextStyle(color: n800, fontSize: 16),
          ),
        ),
      ),
      backgroundColor: b500,
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: messagesRef
                  .orderBy("createdAt", descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }

                List<Chatmodel> messagesList = snapshot.data!.docs.map((doc) {
                  return Chatmodel.fromJison(
                    doc.data() as Map<String, dynamic>,
                  );
                }).toList();

                return ListView.builder(
                  controller: scrollController,
                  reverse: true,
                  itemCount: messagesList.length,
                  itemBuilder: (context, index) {
                    return messagesList[index].id == userId
                        ? Chatbuble(message: messagesList[index])
                        : FriendChatbuble(message: messagesList[index]);
                  },
                );
              },
            ),
          ),

          // كتابة الرسالة:
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: controller,
              onSubmitted: (text) => sendMessage(messagesRef, text),
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(width * .03),
                  borderSide: BorderSide(color: b200, width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(width * .03),
                  borderSide: BorderSide(color: b200, width: 1.5),
                ),
                // border: OutlineInputBorder(
                //   borderRadius: BorderRadius.circular(10),
                //   borderSide: BorderSide(color: p500),
                // ),
                hintText: "Type a message...",
                suffixIcon: IconButton(
                  icon: Icon(Icons.send, color: p500),
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      sendMessage(messagesRef, controller.text);
                    }
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void sendMessage(CollectionReference messagesRef, String text) async {
    // إضافة الرسالة في subcollection
    await messagesRef.add({
      "message": text,
      "id": userId,
      "createdAt": FieldValue.serverTimestamp(),
    });

    // تحديث الـ chat doc نفسه
    List<String> ids = [userId, techId]..sort();
    String chatId = "${ids[0]}_${ids[1]}";

    await FirebaseFirestore.instance.collection("chats").doc(chatId).set({
      "lastMessage": text,
      "lastTime": FieldValue.serverTimestamp(),
      "userId": userId,
      "technicianId": techId,
    }, SetOptions(merge: true));

    controller.clear();

    scrollController.animateTo(
      0,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }
}
