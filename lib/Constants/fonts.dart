import 'package:flutter/material.dart';

class AppTextStyles {
  static const String fontFamily = "Poppins";

  static double _scale(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width / 375;
  }

  //Regular
  static TextStyle rtext_6xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 40 * _scale(context),
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle rtext_5xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 36 * _scale(context),
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle rtext_4xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 32 * _scale(context),
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle rtext_3xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 28 * _scale(context),
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle rtext_2xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 24 * _scale(context),
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle rtext_1xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 20 * _scale(context),
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle rtext_1lg(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 16 * _scale(context),
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle rtext_1base(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 12 * _scale(context),
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle rtext_1sm(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 8 * _scale(context),
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  //Medium
  static TextStyle mtext_6xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 40 * _scale(context),
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle mtext_5xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 36 * _scale(context),
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle mtext_4xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 32 * _scale(context),
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle mtext_3xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 28 * _scale(context),
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle mtext_2xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 24 * _scale(context),
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle mtext_1xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 20 * _scale(context),
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle mtext_1lg(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 16 * _scale(context),
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle mtext_1base(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 12 * _scale(context),
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle mtext_1sm(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 8 * _scale(context),
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  //Semibold
  static TextStyle stext_6xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 40 * _scale(context),
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle stext_5xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 36 * _scale(context),
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle stext_4xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 32 * _scale(context),
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle stext_3xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 28 * _scale(context),
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle stext_2xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 24 * _scale(context),
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle stext_1xl(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 20 * _scale(context),
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle stext_1lg(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 16 * _scale(context),
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle stext_1base(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 12 * _scale(context),
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle stext_1sm(
    BuildContext context, {
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: 8 * _scale(context),
      fontWeight: FontWeight.w600,
      color: color,
    );
  }
}
