import 'package:flutter/material.dart';

import '../../../core/resources/assets_manager.dart';
import '../../../core/resources/colors_manager.dart';

class TasbehTab extends StatefulWidget {
  const TasbehTab({super.key});

  @override
  State<TasbehTab> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<TasbehTab> {
  int counter = 0;
  int zikrIndex = 0;
  double rotationAngle = 0.0;

  final List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
  ];

  void onTasbeehTap() {
    setState(() {
      counter++;
      rotationAngle += 30.0;
      if (counter == 33) {
        counter = 0;
        zikrIndex = (zikrIndex + 1) % azkar.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              ImageAssets.sebhaBg,
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: ColorsManager.black.withOpacity(0.5),
            ),
          ),
          Center(
            child: Column(

              children: [
                Image.asset(
                  ImageAssets.islamiLogo,
                  height: 200,
                ),
                SizedBox(height: 20),
                Text(
                  "سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),
                GestureDetector(
                  onTap: onTasbeehTap,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Column(
                        children: [
                          Image.asset(
                            ImageAssets.sebhahead,
                            width: 50,
                            height: 50,
                          ),
                          AnimatedRotation(
                            turns: rotationAngle / 360,
                            duration:  Duration(milliseconds: 300),
                            child: Image.asset(
                              ImageAssets.sebhabody,
                              width: 300,
                              height: 300,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            azkar[zikrIndex],
                            style: TextStyle(
                              fontSize:36,
                              color: ColorsManager.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "$counter",
                            style: TextStyle(
                              fontSize: 28,
                              color: ColorsManager.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}