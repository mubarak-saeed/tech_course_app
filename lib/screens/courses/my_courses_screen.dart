import 'package:awesome_alert/awesome_alert.dart';
import 'package:flutter/material.dart';
import 'package:tech_app/widgets/custom_appar.dart';
import 'package:tech_app/widgets/custom_button.dart';

class MyCoursesScreen extends StatelessWidget {
  const MyCoursesScreen({super.key});
  static String id = 'my coursee=s';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'كورساتي'),
      body: Center(
        child: CustomButton(
          text: 'add',
          onPressed: () {
            AwesomeAlert(
              context: context,
            ).alertImage(path: 'assets/images/logo.jpg', type: 1);
          },
        ),
      ),
    );
  }
}
