import 'package:auto_help/GetStarted/phone_number.dart';
import 'package:auto_help/componants/manu_button.dart';
import 'package:flutter/material.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              width: width,
              child: Image.asset(
                "assets/png_images/man with background (3).png",

                fit: BoxFit.cover,
              ),
            ),

            Spacer(flex: 1),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.06),
              child: Column(
                children: [
                  MenuButton(
                    text: "Customer",
                    onTap: () {
                      final String type = "Customer";
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PhoneNumber(type: type),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: height * 0.02),
                  MenuButton(
                    text: "Technican",
                    onTap: () {
                      final String type = "Technican";
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PhoneNumber(type: type),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: height * 0.02),
                  MenuButton(
                    text: "Vistor",
                    onTap: () {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(builder: (context) => const Page3()),
                      // );
                    },
                  ),
                ],
              ),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
