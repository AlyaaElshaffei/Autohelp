// import 'package:flutter/material.dart';
// import 'data.dart';

// class HistoryScreen extends StatelessWidget {
//   const HistoryScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text(
//             "History",
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//           automaticallyImplyLeading: false,
//           bottom: PreferredSize(
//             preferredSize: const Size.fromHeight(40.0),
//             child: Container(
//               margin: const EdgeInsets.symmetric(horizontal: 10),
//               decoration: BoxDecoration(
//                 color: Colors.grey[200],
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: TabBar(
//                 indicator: BoxDecoration(
//                   borderRadius: BorderRadius.circular(30),
//                   color: Colors.orange,
//                 ),
//                 labelColor: Colors.white,
//                 unselectedLabelColor: Colors.black,
//                 tabs: const [
//                   Tab(text: "Completed"), // الصفحة 4
//                   Tab(text: "In Progress"), // الصفحة 2
//                   Tab(text: "Cancelled"), // الصفحة 3
//                 ],
//               ),
//             ),
//           ),
//         ),
//         body: TabBarView(
//           children: [
//             _HistoryList(status: 'completed'),
//             _HistoryList(status: 'in_progress'),
//             _HistoryList(status: 'cancelled'),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // Widget لبناء قائمة الطلبات حسب الحالة
// class _HistoryList extends StatelessWidget {
//   final String status;
//   const _HistoryList({required this.status});

//   @override
//   Widget build(BuildContext context) {
//     final filteredList = mockHistory.where((t) => t.status == status).toList();

//     if (status == 'cancelled' && filteredList.isEmpty) {
//       // محاكاة لـ "Cancelled Successfully" (الصفحة 3)
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.check_circle, color: Colors.green, size: 100),
//             SizedBox(height: 20),
//             Text(
//               "Cancelled Successfully",
//               style: TextStyle(fontSize: 18, color: Colors.grey),
//             ),
//           ],
//         ),
//       );
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.all(15),
//       itemCount: filteredList.length,
//       itemBuilder: (context, index) {
//         final item = filteredList[index];
//         return Padding(
//           padding: const EdgeInsets.only(bottom: 15),
//           child: _HistoryCard(technician: item, status: status),
//         );
//       },
//     );
//   }
// }

// // Card لتمثيل طلب واحد
// class _HistoryCard extends StatelessWidget {
//   final Technician technician;
//   final String status;
//   const _HistoryCard({required this.technician, required this.status});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(15),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 30,
//                 backgroundImage: AssetImage(technician.imageUrl),
//               ),
//               const SizedBox(width: 15),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       technician.name,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     Text(
//                       technician.service,
//                       style: const TextStyle(color: Colors.black54),
//                     ),
//                     Row(
//                       children: [
//                         const Text(
//                           "\$55",
//                           style: TextStyle(color: Colors.grey),
//                         ),
//                         const SizedBox(width: 5),
//                         Text(
//                           "${technician.distance}km",
//                           style: const TextStyle(color: Colors.grey),
//                         ),
//                         const SizedBox(width: 5),
//                         const Icon(Icons.star, color: Colors.orange, size: 14),
//                         Text(
//                           "${technician.rating}",
//                           style: const TextStyle(color: Colors.orange),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 15),

//           // الأزرار حسب حالة الطلب
//           if (status == 'in_progress')
//             ElevatedButton(
//               onPressed: () {
//                 // محاكاة الإلغاء
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Order Cancelled!')),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.red,
//                 minimumSize: const Size(double.infinity, 45),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               child: const Text(
//                 "Cancel",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),

//           if (status == 'completed')
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () {
//                       /* طلب مرة أخرى */
//                     },
//                     style: OutlinedButton.styleFrom(
//                       foregroundColor: Colors.blue,
//                       side: const BorderSide(color: Colors.blue),
//                       padding: const EdgeInsets.all(12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                     child: const Text(
//                       "Request Again",
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () {
//                       Navigator.pushNamed(
//                         context,
//                         '/rate',
//                       ); // التنقل إلى صفحة التقييم
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       padding: const EdgeInsets.all(12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                     child: const Text(
//                       "Rate Now",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//         ],
//       ),
//     );
//   }
// }
