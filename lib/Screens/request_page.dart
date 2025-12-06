import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/Screens/history.dart';
import 'package:auto_help/componants/custom_buttom.dart';
import 'package:auto_help/componants/custom_text_field.dart';
import 'package:auto_help/cubit/mcubit/mapcubit.dart';
import 'package:auto_help/cubit/mcubit/mstates.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: must_be_immutable
class RequestPage extends StatelessWidget {
  RequestPage({
    super.key,
    required this.techid,
    required this.name,
    required this.phone,
    required this.distance,
  });
  final String techid;
  final String phone;
  final String name;
  final String distance;
  final serviceController = TextEditingController();
  final priceController = TextEditingController();
  final infoController = TextEditingController();
  final locationController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  double lat = 0;
  double lon = 0;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Request a services",
          style: AppTextStyles.mtext_1xl(context),
        ),
        centerTitle: true,

        leading: IconButton(
          padding: EdgeInsets.symmetric(vertical: width * .03),
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_rounded, color: n800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Padding(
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
                              Text(
                                name,
                                style: AppTextStyles.mtext_1lg(context),
                              ),
                              Text(
                                phone,
                                style: AppTextStyles.rtext_1base(context),
                              ),
                            ],
                          ),
                          SizedBox(width: width * .1),
                          Text(
                            "$distance km",
                            style: AppTextStyles.rtext_1base(context),
                          ),
                          SizedBox(width: width * .02),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: width * .1),
                  CustomTextField(
                    controller: serviceController,
                    text: "type of request",
                    valid: (val) {
                      if (val == null || val.isEmpty) {
                        return "field id requied";
                      }

                      return null;
                    },
                    ob: false,
                    icon: null,
                  ),
                  SizedBox(height: width * .03),
                  CustomTextField(
                    controller: priceController,
                    text: "price",
                    valid: (val) {
                      if (val == null || val.isEmpty || val == '0') {
                        return "field id requied";
                      }

                      return null;
                    },
                    ob: false,
                    icon: null,
                  ),
                  SizedBox(height: width * .03),

                  BlocBuilder<MapCubit, MapState>(
                    builder: (context, state) {
                      final mapCubit = context.read<MapCubit>();

                      Widget suffixIcon = GestureDetector(
                        onTap: () {
                          mapCubit.getCurrentLocation(); // نجيب الإحداثيات
                        },
                        child: Icon(
                          Icons.location_on_outlined,
                          color: Colors.red,
                        ),
                      );

                      if (state is MapLoading) {
                        suffixIcon = const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        );
                      }

                      if (state is MapLoaded) {
                        if (state.currentLocation.latitude != null) {
                          lat = state.currentLocation.latitude!;
                          lon = state.currentLocation.longitude!;

                          // رجع العنوان
                          mapCubit.getAddressFromLatLng(lat, lon).then((
                            address,
                          ) {
                            locationController.text = address;
                          });
                        }
                      }

                      return GestureDetector(
                        onTap: () {
                          mapCubit.getCurrentLocation();
                        },
                        child: CustomTextField(
                          controller: locationController,
                          text: "Location",
                          valid: (val) {
                            if (val == null || val.isEmpty) {
                              return "Location is required";
                            }
                            return null;
                          },
                          ob: false,
                          icon: suffixIcon,
                          // 👈 هنا السحر
                        ),
                      );
                    },
                  ),

                  SizedBox(height: width * .03),
                  CustomTextField(
                    controller: infoController,
                    text: "More info",
                    valid: (val) {
                      return null;
                    },
                    ob: false,
                    icon: null,
                  ),
                  SizedBox(height: width * .3),

                  CustomButton(
                    text: Text(
                      "Submit",
                      style: AppTextStyles.rtext_1base(context, color: n500),
                    ),
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        final user = FirebaseAuth.instance.currentUser;

                        if (user == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("You must login first")),
                          );
                          return;
                        }

                        final clientId = user.uid;
                        final technicianId = techid;

                        await FirebaseFirestore.instance
                            .collection("requests")
                            .add({
                              "clientId": clientId,
                              "technicianId": technicianId,
                              "serviceType": serviceController.text,
                              "price": priceController.text,
                              "info": infoController.text,
                              "location": locationController.text,
                              "lat": lat,
                              "lon": lon,
                              "timestamp": FieldValue.serverTimestamp(),
                              "status": "in_progress",
                              "name": name,
                              'distance': distance,
                            });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Request Sent Successfully"),
                            backgroundColor: p500,
                          ),
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HistoryScreen(),
                          ),
                        );
                      }
                    },
                    color: p500,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
