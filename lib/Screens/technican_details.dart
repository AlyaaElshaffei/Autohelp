import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/Screens/chatpage.dart';
import 'package:auto_help/Screens/request_page.dart';
import 'package:auto_help/Screens/reviews/reviews.dart';
import 'package:auto_help/componants/custom_buttom.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class TechnicanDetails extends StatelessWidget {
  const TechnicanDetails({
    super.key,
    required this.name,
    required this.techid,
    required this.phone,
    required this.distance,
  });
  final String name;
  final String techid;
  final String phone;
  final String distance;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_rounded),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(width * .06),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    "assets/png_images/image 1.png",
                    height: width * .5,
                  ),
                ),
                SizedBox(height: width * .02),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(name, style: AppTextStyles.mtext_1lg(context)),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PrivateChatPage(
                                  userId:
                                      FirebaseAuth.instance.currentUser!.uid,
                                  techId: techid,
                                ),
                              ),
                            );
                          },
                          icon: Icon(Icons.message, color: p500),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: width * .02),
                Align(
                  alignment: Alignment.centerRight,
                  child: FloatingActionButton.extended(
                    heroTag: 'need_help_btn',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RequestPage(
                            techid: techid,
                            name: name,
                            phone: phone,
                            distance: distance,
                          ),
                        ),
                      );
                    },
                    label: Text(
                      "Ask a request",
                      style: TextStyle(color: n500, fontSize: 15),
                    ),

                    backgroundColor: p500,
                  ),
                ),
                SizedBox(height: width * .3),

                CustomButton(
                  text: Text(
                    "ViewReviews",
                    style: AppTextStyles.stext_1xl(context, color: n500),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          TechnicianReviewsPage(techId: techid),
                    ),
                  ),
                  color: p500,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
