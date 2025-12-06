import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    required this.text,
    required this.valid,
    required this.ob,
    @required this.icon,
    this.onFieldSubmitted,
  });
  final TextEditingController controller;
  final String text;
  final String? Function(String?)? valid;
  final bool ob;
  final Widget? icon;
  final void Function(String)? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return TextFormField(
      controller: controller,
      validator: valid,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      obscureText: ob,
      onFieldSubmitted: onFieldSubmitted,

      decoration: InputDecoration(
        suffixIcon: icon,
        contentPadding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.03,
        ),
        labelText: text,
        labelStyle: AppTextStyles.stext_1base(context, color: n600),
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
    );
  }
}
