import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Widget text;
  final VoidCallback onTap;
  final Color color;
  final double? fontSize;
  final double? verticalPadding;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.color,
    this.fontSize,
    this.verticalPadding,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          vertical: verticalPadding ?? height * 0.02,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(width * 0.03),
        ),

        child: text,
      ),
    );
  }
}

class CustomButtonWithImage extends StatelessWidget {
  final Widget text;
  final VoidCallback onTap;
  final Color color;
  final double? fontSize;
  final double? verticalPadding;

  const CustomButtonWithImage({
    super.key,
    required this.text,
    required this.onTap,
    required this.color,
    this.fontSize,
    this.verticalPadding,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          vertical: verticalPadding ?? height * 0.02,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(width * 0.03),
        ),
        child: Center(child: text),
      ),
    );
  }
}
