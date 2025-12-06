import 'package:auto_help/Constants/cololrs.dart';
import 'package:auto_help/Constants/fonts.dart';
import 'package:auto_help/onboarding/MainMenuScreen.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> pages = [
    {
      "image": "assets/png_images/man with background.png",
      "title": "Drive with peace of mind",
      "subtitle":
          "Get quick access to car maintenance and emergency services anytime,anywhere.",
    },
    {
      "image": "assets/png_images/man with background (1).png",
      "title": "Help when you need it most",
      "subtitle":
          "If your car breaks down, Auto Help connects you instantly to nearby rescue services.",
    },
    {
      "image": "assets/png_images/man with background (2).png",
      "title": "Simple. Fast. Reliable",
      "subtitle":
          "Manage your car’s needs, track requests and get back on the road with just a tap.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.all(0),
        child: Column(
          children: [
            // PAGE VIEW
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: width,
                        child: Image.asset(
                          pages[index]["image"]!,

                          fit: BoxFit.cover,
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                        child: Column(
                          children: [
                            SizedBox(height: height * 0.04),
                            Text(
                              pages[index]["title"]!,
                              style: AppTextStyles.mtext_1xl(
                                context,
                                color: n800,
                              ),

                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: height * 0.02),
                            Text(
                              pages[index]["subtitle"]!,
                              style: AppTextStyles.rtext_1lg(
                                context,
                                color: n300,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            SizedBox(height: height * 0.02),

            // DOTS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: height * .012,
                  width: _currentIndex == index ? height * .04 : height * .012,
                  decoration: BoxDecoration(
                    color: _currentIndex == index ? s500 : n200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            SizedBox(height: height * 0.03),

            // BOTTOM ROW
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.06),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // SKIP / BACK
                  GestureDetector(
                    onTap: () {
                      if (_currentIndex == 0) return;
                      _controller.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: Text(
                      _currentIndex == 0 ? "Skip" : "Back",
                      style: AppTextStyles.rtext_1lg(context, color: n300),
                    ),
                  ),

                  _currentIndex == pages.length - 1
                      ? GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MainMenuScreen(),
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.08,
                              vertical: height * 0.015,
                            ),
                            decoration: BoxDecoration(
                              color: p500,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              "Get Started",
                              style: TextStyle(
                                color: n500,
                                fontSize: width * 0.045,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: CircleAvatar(
                            radius: width * 0.07,
                            backgroundColor: p500,
                            child: Icon(
                              Icons.double_arrow_rounded,
                              color: n500,
                            ),
                          ),
                        ),
                ],
              ),
            ),

            SizedBox(height: height * 0.04),
          ],
        ),
      ),
    );
  }
}
