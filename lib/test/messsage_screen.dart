// import 'package:flutter/material.dart';
// import 'data.dart'; // استيراد mockMessages

// class MessagesScreen extends StatelessWidget {
//   const MessagesScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Auto Car",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         actions: const [
//           Padding(
//             padding: EdgeInsets.only(right: 15.0),
//             child: Icon(Icons.notifications_none),
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // شريط البحث
//           Padding(
//             padding: const EdgeInsets.all(15.0),
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: "Search",
//                 prefixIcon: const Icon(Icons.search, color: Colors.grey),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(15),
//                   borderSide: BorderSide.none,
//                 ),
//                 filled: true,
//                 fillColor: Colors.grey[100],
//                 contentPadding: const EdgeInsets.symmetric(vertical: 0),
//               ),
//             ),
//           ),

//           // قائمة المحادثات
//           Expanded(
//             child: ListView.builder(
//               itemCount: mockMessages.length,
//               itemBuilder: (context, index) {
//                 final message = mockMessages[index];
//                 return ListTile(
//                   leading: CircleAvatar(
//                     radius: 25,
//                     backgroundImage: AssetImage(message.imageUrl),
//                   ),
//                   title: Text(
//                     message.name,
//                     style: const TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   subtitle: Text(
//                     message.message,
//                     style: const TextStyle(color: Colors.grey),
//                   ),
//                   trailing: Text(
//                     message.time,
//                     style: const TextStyle(color: Colors.grey),
//                   ),
//                   onTap: () {
//                     // التنقل إلى شاشة المحادثة الفعلية
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
