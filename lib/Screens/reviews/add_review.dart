import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddReviewPage extends StatefulWidget {
  final String techId; // ID الخاص بالفني

  const AddReviewPage({super.key, required this.techId});

  @override
  State<AddReviewPage> createState() => _AddReviewPageState();
}

class _AddReviewPageState extends State<AddReviewPage> {
  double rating = 0; // قيمة التقييم
  final TextEditingController commentController = TextEditingController();
  bool loading = false;

  Future<void> submitReview() async {
    if (rating == 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please select a rating")));
      return;
    }

    setState(() => loading = true);

    final user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance
        .collection("technicians")
        .doc(widget.techId)
        .collection("reviews")
        .add({
          "rating": rating,
          "comment": commentController.text.trim(),
          "userId": user?.uid,
          "createdAt": DateTime.now(),
        });

    setState(() => loading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Review submitted successfully")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Review")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Your Rating", style: TextStyle(fontSize: 18)),

            const SizedBox(height: 10),

            RatingBar.builder(
              initialRating: 0,
              minRating: 1,
              itemSize: 40,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemBuilder: (context, _) =>
                  const Icon(Icons.star, color: Colors.amber),
              onRatingUpdate: (value) {
                setState(() => rating = value);
              },
            ),

            const SizedBox(height: 20),

            const Text("Your Comment:", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),

            TextField(
              controller: commentController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Write your review...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: loading ? null : submitReview,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Submit Review", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
