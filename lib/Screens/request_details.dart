import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/componants/custom_buttom.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class RequestDetails extends StatelessWidget {
  const RequestDetails({
    super.key,
    required this.docId,
    required this.name,
    required this.price,
    required this.distance,
    required this.service,
    required this.locaction,
  });
  final String docId;
  final String price;
  final String name;
  final String distance;
  final String service;
  final String locaction;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(width * .06),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(width * .02),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage(
                        "assets/png_images/image 1.png",
                      ),
                      radius: width * .1,
                    ),
                    SizedBox(width: width * .05),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(name, style: AppTextStyles.mtext_1lg(context)),
                      ],
                    ),
                    SizedBox(width: width * .2),
                    Text(
                      "$distance km",
                      style: AppTextStyles.rtext_1base(context),
                    ),
                    SizedBox(width: width * .02),
                  ],
                ),
              ),
            ),
            SizedBox(width: width * .05),
            Text("Type of services", style: AppTextStyles.rtext_1base(context)),
            Container(
              color: n500,
              width: double.infinity,
              child: Text(service, style: AppTextStyles.rtext_1base(context)),
            ),
            SizedBox(width: width * .05),
            Text("price", style: AppTextStyles.rtext_1base(context)),
            Container(
              color: n500,
              width: double.infinity,
              child: Text(price, style: AppTextStyles.rtext_1base(context)),
            ),
            SizedBox(width: width * .05),
            Text("location", style: AppTextStyles.rtext_1base(context)),
            Container(
              color: n500,
              width: double.infinity,
              child: Text(locaction, style: AppTextStyles.rtext_1base(context)),
            ),
            SizedBox(width: width * .05),
            CustomButton(
              text: Text(
                "Confirm Completion",
                style: AppTextStyles.mtext_1lg(context, color: n500),
              ),
              onTap: () {
                FirebaseFirestore.instance
                    .collection('requests')
                    .doc(docId) // 🔴 استخدم docId
                    .update({'status': 'completed'});
              },

              color: p500,
            ),
          ],
        ),
      ),
    );
  }
}
