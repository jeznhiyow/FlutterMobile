import 'package:flutter/material.dart';
import '../navigation/main_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int index = 0;

  final pages = [
    {
      "title": "Understand Your Risk",
      "desc": "Get a personalized disaster risk score.",
      "image": "assets/start1.png"
    },
    {
      "title": "Act Early",
      "desc": "Receive simple actions before disasters.",
      "image": "assets/start2.png"
    },
    {
      "title": "Stay Calm, Stay Safe",
      "desc": "Real-time alerts and guidance.",
      "image": "assets/start3.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: controller,
        itemCount: pages.length,
        onPageChanged: (i) => setState(() => index = i),
        itemBuilder: (_, i) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(pages[i]['image']!),
                const SizedBox(height: 40),
                Text(
                  pages[i]['title']!,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(pages[i]['desc']!),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    if (i == pages.length - 1) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => MainScreen()),
                      );
                    } else {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );
                    }
                  },
                  child: Text(i == pages.length - 1 ? "Get Started" : "Next"),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}