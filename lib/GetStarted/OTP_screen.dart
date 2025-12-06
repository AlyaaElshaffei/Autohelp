import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/GetStarted/login_screen.dart';
import 'package:auto_help/componants/custom_buttom.dart';
import 'package:email_otp/email_otp.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({
    super.key,
    required this.email,
    required this.type,
    required this.phone,
  });
  final String email;
  final String type;
  final String phone;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  TextEditingController otpController = TextEditingController();

  void _verifyOtp() async {
    EmailOTP.config(
      appEmail: "contact@hdevcoder.com",
      appName: "Email OTP",
      otpLength: 4,
      otpType: OTPType.numeric,
      emailTheme: EmailTheme.v1,
    );

    bool verified = await EmailOTP.verifyOTP(otp: otpController.text.trim());

    if (!mounted) return;

    if (verified) {
      try {
        await FirebaseAuth.instance.sendPasswordResetEmail(email: widget.email);

        // 🔹 عرض Dialog بعد إرسال البريد
        if (!mounted) return;
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(
              "Hint",
              style: AppTextStyles.stext_3xl(context, color: s500),
              textAlign: TextAlign.center,
            ),
            content: Text(
              "A password reset link has been sent to\n${widget.email}\nPlease check your email to reset your password",
              style: AppTextStyles.rtext_1base(context, color: p500),
            ),

            actions: [
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          LoginScreen(type: widget.type, phone: widget.phone),
                    ),
                  );
                },
                child: Text(
                  "OK",
                  style: AppTextStyles.mtext_2xl(context, color: s500),
                ),
              ),
            ],
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to send reset email: $e")),
        );
      }
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Invalid OTP ")));

      otpController.clear();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(width * .06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "An Authentication code has been sent ",
              style: AppTextStyles.rtext_1lg(context, color: n300),
            ),
            Row(
              children: [
                Text(
                  "to ",
                  style: AppTextStyles.rtext_1lg(context, color: n300),
                ),
                Text(
                  widget.email,
                  style: AppTextStyles.rtext_1lg(context, color: s500),
                ),
              ],
            ),
            SizedBox(height: width * .08),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * .15),
              child: PinCodeTextField(
                appContext: context,
                length: 4,
                controller: otpController,
                keyboardType: TextInputType.number,
                autoFocus: true,
                animationType: AnimationType.scale,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(10),
                  fieldHeight: width * .12,
                  fieldWidth: width * .12,
                  activeColor: Colors.blue,
                  inactiveColor: Colors.grey.shade400,
                  selectedColor: Colors.blue,
                  activeFillColor: Colors.white,
                  selectedFillColor: Colors.white,
                  inactiveFillColor: Colors.grey.shade200,
                ),
                enableActiveFill: true,
                onChanged: (_) {},
                onCompleted: (_) => _verifyOtp(),
              ),
            ),

            SizedBox(height: width * .04),

            CustomButton(
              text: Text(
                "Submit",
                style: AppTextStyles.mtext_1lg(context, color: n500),
              ),
              onTap: _verifyOtp,
              color: p500,
            ),
          ],
        ),
      ),
    );
  }
}
