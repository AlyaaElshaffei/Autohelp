// import 'package:flutter/material.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Profile",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         automaticallyImplyLeading: false,
//       ),
//       body: ListView(
//         padding: const EdgeInsets.all(20.0),
//         children: [
//           // معلومات المستخدم
//           const Row(
//             children: [
//               CircleAvatar(
//                 radius: 40,
//                 backgroundImage: AssetImage(
//                   "assets/png_images/man with background (1).png",
//                 ),
//               ),
//               SizedBox(width: 15),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Arnold Mark",
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                   ),
//                   Text(
//                     "arnoldmark29@gmail.com",
//                     style: TextStyle(color: Colors.grey),
//                   ),
//                 ],
//               ),
//             ],
//           ),

//           const SizedBox(height: 30),

//           // قائمة الإعدادات
//           _ProfileOption(
//             icon: Icons.edit_note,
//             title: "Edit Profile",
//             onTap: () {},
//           ),
//           _ProfileOption(icon: Icons.language, title: "Language", onTap: () {}),
//           _ProfileOption(
//             icon: Icons.account_balance_wallet,
//             title: "Wallet",
//             onTap: () {},
//           ),
//           _ProfileOption(
//             icon: Icons.description,
//             title: "Terms and Conditions",
//             onTap: () {},
//           ),
//           _ProfileOption(
//             icon: Icons.favorite_border,
//             title: "Favourite",
//             onTap: () {},
//           ),

//           const Divider(height: 30),

//           // تسجيل الخروج
//           _ProfileOption(
//             icon: Icons.logout,
//             title: "Log Out",
//             color: Colors.red,
//             onTap: () {
//               ScaffoldMessenger.of(
//                 context,
//               ).showSnackBar(const SnackBar(content: Text('Logged Out!')));
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// // Widget لتمثيل خيار في قائمة الإعدادات
// class _ProfileOption extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final VoidCallback onTap;
//   final Color? color;

//   const _ProfileOption({
//     required this.icon,
//     required this.title,
//     required this.onTap,
//     this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       leading: Icon(icon, color: color ?? Colors.black),
//       title: Text(
//         title,
//         style: TextStyle(
//           fontWeight: FontWeight.w500,
//           color: color ?? Colors.black,
//         ),
//       ),
//       trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//       onTap: onTap,
//       contentPadding: EdgeInsets.zero,
//     );
//   }
// }
