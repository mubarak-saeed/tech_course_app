import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '/helper/session.dart';
import '/screens/auth/login_screen.dart';
import '/screens/home_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  static String id = 'onboarding';

  Future<void> _finishOnboarding(BuildContext context) async {
    await Session.setFirstTimeFalse();
    final logged = await Session.isLoggedIn();
    if (logged) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    } else {
      Navigator.pushReplacementNamed(context, LoginScreen.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: IntroductionScreen(
        pages: [
          PageViewModel(
            title: "مرحبا بك في TechCourse",
            body: "منصة تعليمية لتأهيلك لسوق العمل",
            image: Center(
              child: Image.asset('assets/images/welcome1.png', height: 175),
            ),
          ),
          PageViewModel(
            title: "دورات متنوعة",
            body: "اختر من بين مئات الكورسات العملية",
            image: Center(
              child: Image.asset('assets/images/welcome1.png', height: 175),
            ),
          ),
          PageViewModel(
            title: "ابدأ التعلم",
            body: "انضم الآن وابدأ مسيرتك المهنية",
            image: Center(
              child: Image.asset('assets/images/welcome1.png', height: 175),
            ),
          ),
        ],
        onDone: () => _finishOnboarding(context),
        showSkipButton: true,
        onSkip: () => _finishOnboarding(context),
        skip: const Text('تخطي'),
        next: const Icon(Icons.arrow_forward),
        done: const Text('ابدأ', style: TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }
}
