import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Screens/request_details.dart';
import 'package:auto_help/Screens/reviews/add_review.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "History",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          automaticallyImplyLeading: false,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(40.0),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: n500,
                borderRadius: BorderRadius.circular(10),
              ),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: s500,
                ),
                labelColor: n500,
                unselectedLabelColor: n800,
                tabs: [
                  Tab(text: "Completed"),
                  Tab(text: "In Progress"),
                  Tab(text: "Cancelled"),
                ],
              ),
            ),
          ),
        ),
        body: const TabBarView(
          children: [
            RequestList(status: 'completed'),
            RequestList(status: 'in_progress'),
            RequestList(status: 'cancelled'),
          ],
        ),
      ),
    );
  }
}

class RequestList extends StatelessWidget {
  final String status;
  const RequestList({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('requests')
          .where('clientId', isEqualTo: userId)
          .where('status', isEqualTo: status)
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  status == 'cancelled' ? Icons.check_circle : Icons.info,
                  color: status == 'cancelled' ? Colors.green : Colors.grey,
                  size: 100,
                ),
                const SizedBox(height: 20),
                Text(
                  status == 'cancelled'
                      ? "Cancelled Successfully"
                      : "No requests yet",
                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final docSnap = snapshot.data!.docs[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: RequestCard(
                requestData: docSnap.data() as Map<String, dynamic>,
                docId: docSnap.id, // 🔴 مرر الـ ID هنا
                status: status,
              ),
            );
          },
        );
      },
    );
  }
}

class RequestCard extends StatelessWidget {
  final Map<String, dynamic> requestData;
  final String status;
  final String docId;

  const RequestCard({
    super.key,
    required this.requestData,
    required this.status,
    required this.docId,
  });

  @override
  Widget build(BuildContext context) {
    final technicianName = requestData['name'] ?? "Technician";
    final service = requestData['serviceType'] ?? "";
    final price = requestData['price'] ?? "";
    final distance = requestData['distance'] ?? "0";
    final status = requestData['status'] ?? "";
    final imageUrl =
        requestData['technicianImage'] ?? "assets/png_images/image 1.png";
    final address = requestData['location'] ?? "";
    final techid = requestData['technicianId'] ?? "";

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RequestDetails(
              docId: docId,
              name: requestData['name'],
              price: requestData['price'],
              distance: requestData['distance'],
              service: requestData['serviceType'],
              locaction: address,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(radius: 30, backgroundImage: AssetImage(imageUrl)),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        technicianName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        service,
                        style: const TextStyle(color: Colors.black54),
                      ),
                      Row(
                        children: [
                          Text(
                            "\$$price",
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(width: 30),
                          Text(
                            "${distance}km",
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            if (status == 'in_progress')
              ElevatedButton(
                onPressed: () {
                  FirebaseFirestore.instance
                      .collection('requests')
                      .doc(docId) // 🔴 استخدم docId
                      .update({'status': 'cancelled'});
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Cancel",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            if (status == 'cancelled')
              ElevatedButton(
                onPressed: () {
                  FirebaseFirestore.instance
                      .collection('requests')
                      .doc(docId) // 🔴 استخدم docId
                      .update({'status': 'in_progress'});
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: p500,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Request Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            if (status == 'completed')
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddReviewPage(techId: techid),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: p500,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Rate now",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ElevatedButton(
              onPressed: () {
                FirebaseFirestore.instance
                    .collection('requests')
                    .doc(docId) // 🔴 استخدم docId
                    .update({'status': 'in_progress'});
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: p500,
                minimumSize: const Size(double.infinity, 45),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                "Request again",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
