import 'package:flutter/material.dart';
import 'package:islami_app_online_sat/core/resources/assets_manager.dart';
import 'package:islami_app_online_sat/core/resources/colors_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:islami_app_online_sat/core/routes_manager/routes_manager.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  PageController pageController = PageController();
  int currentPage = 0;

  List<Map<String, String>> pages = [
    {
      "image": (ImageAssets.welcomelogo),
      "title": "Welcome to Islami App",
      "subtitle": "Your guide for Islamic content"
    },
    {
      "image":(ImageAssets.masgd),
      "title": "Welcome to Islami",
      "subtitle":  "We Are Very Excited To Have You In Our\nCommunity",

    },
    {
      "image": (ImageAssets.mshf),
      "title": "Reading the Quran",
      "subtitle": "Read, and your Lord is the Most Generous"
    },
    {
      "image": (ImageAssets.doaa),
      "title": "Bearish",
      "subtitle": "Praise the name of your Lord, the Most\n High"
    },
    {
      "image": (ImageAssets.microfone),
      "title": "Holy Quran Radio",
      "subtitle": "You can listen to the Holy Quran Radio\nthrough the application for free and easily"
    },
  ];

  /// بعد ما يخلص أو يضغط Skip
  void finishOnBoarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("is_first_time", true); // نخزن أنه فتح مرة
    Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(pages[index]["image"]!, height: 300),
                      const SizedBox(height: 30),
                      Text(
                        pages[index]["title"]!,
                        style: const TextStyle(
                          fontSize: 22,
                          color: ColorsManager.gold,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        pages[index]["subtitle"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: ColorsManager.gold,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // المؤشر
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                    (index) => Container(
                  margin: const EdgeInsets.all(4),
                  width: currentPage == index ? 16 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentPage == index ? ColorsManager.gold : ColorsManager.grey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // الأزرار
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [ currentPage == 0
                    ? const SizedBox()
                  :TextButton(
                    onPressed: finishOnBoarding,
                    child: const Text(
                      "back",
                      style: TextStyle(color: ColorsManager.gold),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (currentPage == pages.length - 1) {
                        finishOnBoarding();
                      } else {
                        pageController.nextPage(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorsManager.gold,
                    ),
                    child: Text(
                      currentPage == pages.length - 1 ? "Finish" : "Next",
                      style: const TextStyle(color: ColorsManager.black),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
