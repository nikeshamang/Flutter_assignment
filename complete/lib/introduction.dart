import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:weatherapp/feature/login/login_screen.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  OnBoardingPageState createState() => OnBoardingPageState();
}

class OnBoardingPageState extends State<OnBoardingPage> {
  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd(context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  Widget _buildImage(String assetName, [double width = 150]) {
    return Image.asset('assets/$assetName', width: width);
  }

  @override
  Widget build(BuildContext context) {
    const titleStyle = TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    );

    const bodyStyle = TextStyle(
      fontSize: 18,
      color: Colors.white70,
      height: 1.4,
    );

    final pageDecoration = PageDecoration(
      titleTextStyle: titleStyle,
      bodyTextStyle: bodyStyle,
      imagePadding: const EdgeInsets.only(top: 40),
      pageColor: Colors.blueGrey.shade900,
      contentMargin: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
    );

    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: Colors.blueGrey.shade900,
      allowImplicitScrolling: true,
      infiniteAutoScroll: false,
      pages: [
        // ✅ Page 1 — TWO images stacked
        PageViewModel(
          title: "Welcome",
          body: "Your trusted weather companion is here!",
          image: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildImage('logos/weatherlogo.jpg'),
                const SizedBox(height: 20),
                _buildImage('logos/NAV.png'),
              ],
            ),
          ),
          decoration: pageDecoration,
        ),

        // ✅ Page 2 — TWO images stacked
        PageViewModel(
          title: "Stay Informed",
          body: "Get real-time weather updates, forecasts, and alerts at a glance.",
          image: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildImage('logos/weatherlogo.jpg'),
                const SizedBox(height: 20),
                _buildImage('logos/NAV.png'),
              ],
            ),
          ),
          decoration: pageDecoration,
        ),

        // ✅ Page 3 — TWO images stacked
        PageViewModel(
          title: "Plan Ahead",
          body: "Plan your day, week, or trip with reliable forecasts.",
          image: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildImage('logos/weatherlogo.jpg'),
                const SizedBox(height: 20),
                _buildImage('logos/NAV.png'),
              ],
            ),
          ),
          decoration: pageDecoration,
        ),
      ],
      onDone: () => _onIntroEnd(context),
      onSkip: () => _onIntroEnd(context),
      showSkipButton: true,
      skip: const Text(
        'Skip',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      next: const Text(
        'Next',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      done: const Text(
        'Get Started',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      dotsDecorator: const DotsDecorator(
        size: Size(10, 10),
        color: Colors.white38,
        activeSize: Size(22, 10),
        activeColor: Colors.white,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25)),
        ),
      ),
      controlsMargin: const EdgeInsets.all(16),
      dotsContainerDecorator: const ShapeDecoration(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(),
      ),
    );
  }
}
