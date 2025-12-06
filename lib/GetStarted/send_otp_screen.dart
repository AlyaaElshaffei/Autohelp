import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/GetStarted/OTP_screen.dart';
import 'package:auto_help/componants/custom_buttom.dart';
import 'package:auto_help/componants/custom_text_field.dart';
import 'package:email_otp/email_otp.dart';
import 'package:flutter/material.dart';

class SendOtp extends StatefulWidget {
  const SendOtp({super.key, required this.type, required this.phone});
  final String type;
  final String phone;

  @override
  State<SendOtp> createState() => _SendOtpState();
}

class _SendOtpState extends State<SendOtp> {
  TextEditingController emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  Future<void> _sendOtp() async {
    EmailOTP.config(
      appEmail: "contact@hdevcoder.com",
      appName: "Email OTP",
      otpLength: 4,
      otpType: OTPType.numeric,
      emailTheme: EmailTheme.v1,
    );

    bool result = await EmailOTP.sendOTP(email: emailController.text.trim());

    if (!mounted) return;

    if (result) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(" OTP has been sent")));

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OtpScreen(
            email: emailController.text.trim(),
            type: widget.type,
            phone: widget.phone,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(" Oops, OTP send failed")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: width * .1,
        leading: IconButton(
          padding: EdgeInsets.symmetric(vertical: width * .03),
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_rounded, color: n800),
        ),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(width * .06),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Forgot Password",
              style: AppTextStyles.stext_1xl(context, color: n800),
            ),
            SizedBox(height: width * .03),
            Text(
              "Enter your email address to reset password",
              style: AppTextStyles.rtext_1lg(context, color: n300),
            ),
            SizedBox(height: width * .06),

            /// Text Field
            Form(
              key: formKey,
              child: CustomTextField(
                controller: emailController,
                text: "Email address",
                ob: false,
                icon: null,
                valid: (val) {
                  if (val == null || val.isEmpty) {
                    return "Email is required";
                  }
                  final emailValid = RegExp(
                    r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$",
                  );
                  if (!emailValid.hasMatch(val)) {
                    return "Enter a valid email";
                  }
                  return null;
                },
                onFieldSubmitted: (val) async {
                  await _sendOtp();
                },
              ),
            ),

            SizedBox(height: width * .05),

            /// Button
            CustomButton(
              text: Text(
                "Reset Password",
                style: AppTextStyles.mtext_1lg(context, color: n500),
              ),
              onTap: () async {
                if (formKey.currentState!.validate()) {
                  await _sendOtp();
                }
              },
              color: p500,
            ),
          ],
        ),
      ),
    );
  }
}
