import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '/screens/auth/login_screen.dart';
import '/helper/constants.dart';
import '/widgets/custom_appar.dart';
import '/screens/home_screen.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static String id = 'splash_screen';

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  String status = 'جاري التحقق ...';
  @override
  void initState() {
    super.initState();
    hideScreen();
  }

  Future<void> hideScreen() async {
    await Future.delayed(const Duration(seconds: 2));

    Future<bool> checkConnectivity() async {
      final connectivityResult = await Connectivity().checkConnectivity();
      bool resp = ConnectivityResult.none != connectivityResult[0];
      return resp;
    }

    Future<bool> checkServer() async {
      try {
        final serverUrl = Uri.parse('$kApiUrl/courses');
        final resp = await http
            .get(serverUrl)
            .timeout(const Duration(seconds: 5));
        return resp.statusCode >= 200 && resp.statusCode < 400;
      } catch (_) {
        return false;
      }
    }

    Future<bool?> showRetryDialog(String title, String message) {
      return showDialog<bool>(
        context: context,
        builder: (context) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text('إغلاق'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
      );
    }

    // Loop: check connectivity, then server. Offer retry for either.
    while (true) {
      setState(() {
        status = 'التحقق من الاتصال ...';
      });
      final hasConn = await checkConnectivity();
      if (!hasConn) {
        final retry = await showRetryDialog(
          'لا يوجد اتصال بالإنترنت',
          'الرجاء التحقق من اتصال الإنترنت ثم المحاولة.',
        );
        if (retry == true) {
          continue;
        } else {
          return;
        }
      }

      setState(() {
        status = 'التحقق من السرفر ...';
      });
      final serverOk = await checkServer();
      if (!serverOk) {
        final retry = await showRetryDialog(
          'تعذر الوصول إلى السرفر',
          'السرفر غير متاح حالياً. هل تريد إعادة المحاولة؟',
        );
        if (retry == true) {
          continue;
        } else {
          return;
        }
      }

      break; // both OK
    }

    // Decide next screen based on SharedPreferences
    setState(() {
      status = 'اكتملت التحقق جاري المتابعة...';
    });
    final prefs = await SharedPreferences.getInstance();
    final isFirstTime = prefs.getBool('isFirstTime') ?? true;
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (isFirstTime) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => OnboardingScreen()),
      );
      return;
    }

    if (isLoggedIn) {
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
    return Scaffold(
      appBar: CustomAppBar(title: 'TechCourse'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              child: ClipOval(
                child: Image.asset('assets/images/logo.jpg', fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Tech',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.blueAccent,
                  ),
                ),
                Text(
                  'Course',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'دورات ',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'تقنية',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Text(
              'للتدريب و التأهيل لسوق العمل',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 50),
            CircularProgressIndicator(
              strokeCap: StrokeCap.round,
              color: kPrimaryColor,
            ),
            SizedBox(height: 20),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Text(status, style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
