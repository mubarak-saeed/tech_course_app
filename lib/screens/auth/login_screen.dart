// ignore_for_file: use_build_context_synchronously

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import 'forgot_password_screen.dart';
import 'register_screen.dart';
import '../home_screen.dart';
import '../../helper/constants.dart';
import '../../api/auth_api.dart';
import '../../helper/show_snack_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_appar.dart';
import '/helper/session.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static String id = 'login page';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLoading = false;
  String? email, password;
  bool obscureText = true;
  Future<bool> login(String email, String password) async {
    final response = await AuthApi.login(email, password);
    if (response.statusCode == 200) {
      return true;
    } else {
      if (kDebugMode) {
        print(response.statusCode);
      }
      return false;
    }
  }

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: CustomAppBar(title: 'تسجيل الدخول'),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Form(
              key: formKey,
              child: ListView(
                children: [
                  CircleAvatar(
                    radius: 40,
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/logo.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Center(
                    child: Text(
                      'TechCourse',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  CustomFormTextField(
                    prefixIcon: Icon(Icons.email),
                    keyboardType: TextInputType.emailAddress,
                    labelText: 'البريد الإلكتروني',
                    hintText: 'ادخل بريدك الإلكتروني',
                    onChanged: (data) {
                      email = data;
                    },
                  ),
                  CustomFormTextField(
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          obscureText = !obscureText;
                        });
                      },
                      icon: Icon(
                        obscureText ? Icons.visibility_off : Icons.visibility,
                      ),
                    ),
                    prefixIcon: Icon(Icons.no_encryption_gmailerrorred),
                    labelText: 'كلمة المرور',
                    hintText: 'ادخل كلمة المرور',
                    obscureText: obscureText,
                    onChanged: (data) {
                      password = data;
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, ForgotPasswordScreen.id);
                        },
                        child: Text(
                          'هل نسيت كلمة المرور؟    ',
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  CustomButton(
                    text: 'تسجيل الدخول',
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        setState(() {
                          isLoading = true;
                        });
                        try {
                          if (await login(email!, password!)) {
                            await Future.delayed(Duration(seconds: 1), () {
                              showSnackBar(context, 'تم تسجيل الدخول بنجاح');
                            });
                            await Session.setLoggedIn(true);
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              HomeScreen.id,
                              (route) => false,
                            );
                          } else {
                            showSnackBar(
                              context,
                              'عفوا، البريد الإلكتروني أو كلمة المرور غير صحيحة',
                            );
                          }
                        } on Exception catch (e) {
                          showSnackBar(context, e.toString());
                        } finally {
                          setState(() {
                            isLoading = false;
                          });
                        }
                      }
                    },
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'لا يوجد لديك حساب؟  ',
                        style: TextStyle(color: Colors.black87),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, RegisterScreen.id);
                        },
                        child: Text(
                          'إنشاء حساب',
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton.icon(
                    iconAlignment: IconAlignment.end,
                    icon: Icon(Icons.facebook, color: Colors.white),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF4285F4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      minimumSize: Size(double.infinity, 48),
                    ),
                    onPressed: () {},
                    label: Text(
                      'تسجيل الدخول بحساب فيسبوك',
                      style: TextStyle(color: kTextColor),
                    ),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton.icon(
                    iconAlignment: IconAlignment.end,
                    icon: Image.asset(
                      'assets/images/google_logo.png',
                      height: 18,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF4285F4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      minimumSize: Size(double.infinity, 48),
                    ),
                    onPressed: () {
                      // Implement Google Sign-In logic here
                    },
                    label: Text(
                      'تسجيل الدخول بحساب جوجل',
                      style: TextStyle(color: kTextColor),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
