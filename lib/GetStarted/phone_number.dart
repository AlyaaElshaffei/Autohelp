import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/GetStarted/sign_up_screen.dart';
import 'package:auto_help/GetStarted/technican_signup.dart';

import 'package:auto_help/componants/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class PhoneNumber extends StatefulWidget {
  const PhoneNumber({super.key, required this.type});
  final String type;

  @override
  State<PhoneNumber> createState() => _PhoneNumberState();
}

class _PhoneNumberState extends State<PhoneNumber> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  FocusNode focusNode = FocusNode();
  bool istrue = false;
  String phoneNumber = "";

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.06,
          vertical: height * .08,
        ),
        child: Form(
          key: _formKey,
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(height: height * 0.04),

                  Text(
                    "Welcome ",
                    style: AppTextStyles.stext_1xl(context, color: n800),
                  ),

                  SizedBox(height: height * 0.03),

                  SizedBox(
                    width: width * .6,
                    child: Text(
                      "Enter your phone number to get started.",
                      style: AppTextStyles.rtext_1lg(context, color: n300),
                    ),
                  ),

                  SizedBox(height: height * 0.08),

                  IntlPhoneField(
                    keyboardType: TextInputType.phone,
                    focusNode: focusNode,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                        vertical: height * 0.02,
                        horizontal: width * 0.03,
                      ),
                      labelText: 'Phone Number',
                      labelStyle: AppTextStyles.stext_1base(
                        context,
                        color: n600,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * .03),
                        borderSide: BorderSide(color: b200, width: 1.5),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * .03),
                        borderSide: BorderSide(color: Colors.green, width: 2),
                      ),

                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * .03),
                        borderSide: BorderSide(color: Colors.red, width: 1.5),
                      ),

                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(width * .03),
                        borderSide: BorderSide(color: Colors.red, width: 2),
                      ),
                    ),
                    languageCode: "en",
                    onChanged: (phone) {
                      phoneNumber = phone.completeNumber;

                      if (_formKey.currentState!.validate()) {
                        setState(() {
                          istrue = true;
                        });
                      } else {
                        setState(() {
                          istrue = false;
                        });
                      }
                    },
                    onCountryChanged: (country) {},
                  ),
                  SizedBox(height: height * .095),
                  CustomButton(
                    text: Text(
                      "confirm",
                      style: AppTextStyles.mtext_1lg(context, color: n500),
                    ),
                    onTap: istrue
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => widget.type == 'Technican'
                                    ? TechnicanSignup(
                                        type: widget.type,
                                        phone: phoneNumber,
                                      )
                                    : SignUpScreen(
                                        type: "Customer",
                                        phone: phoneNumber,
                                      ),
                              ),
                            );
                          }
                        : () {},
                    color: istrue ? p500 : n300,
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
