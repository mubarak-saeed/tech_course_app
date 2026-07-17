// ignore_for_file: use_build_context_synchronously

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:tech_app/widgets/custom_appar.dart';
import '/api/auth_api.dart';
import '/helper/show_snack_bar.dart';
import '/widgets/custom_button.dart';
import '/widgets/custom_text_field.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static String id = 'RegisterScreen';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool isLoading = false;
  GlobalKey<FormState> formKey = GlobalKey();

  late String email, password, confirmPass, name, phone;
  Future<bool> register() async {
    if (confirmPass == password) {
      final response = await AuthApi.register({
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
      });
      if (response.statusCode == 201) {
        return true;
      } else if (response.statusCode == 409) {
        showSnackBar(context, 'هذا الحساب موجود مسبقًا!');
        return false;
      } else {
        if (kDebugMode) {
          print(response.reasonPhrase);
        }
        showSnackBar(context, 'حدث خطأ ما، يرجى المحاولة مرة أخرى');
        return false;
      }
    } else {
      showSnackBar(context, 'كلمة المرور غير متطابقة');
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          // backgroundColor: kPrimaryColor,
          appBar: CustomAppBar(title: 'إنشاء حساب جديد'),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: formKey,
              child: ListView(
                children: [
                  const SizedBox(height: 20),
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
                    labelText: 'الإسم',
                    hintText: 'ادخل إسمك الكامل',
                    onChanged: (data) {
                      name = data;
                    },
                  ),
                  CustomFormTextField(
                    keyboardType: TextInputType.emailAddress,
                    labelText: 'البريد الإلكتروني',
                    hintText: 'ادخل بريدك الإلكتروني',
                    onChanged: (data) {
                      email = data;
                    },
                  ),
                  CustomFormTextField(
                    labelText: 'رقم الهاتف',
                    hintText: 'ادخل رقم هاتفك',
                    onChanged: (data) {
                      phone = data;
                    },
                  ),
                  CustomFormTextField(
                    isRegisterField: true,
                    labelText: 'كلمة المرور',
                    hintText: 'ادخل كلمة المرور',
                    obscureText: true,
                    onChanged: (data) {
                      password = data;
                    },
                  ),
                  CustomFormTextField(
                    labelText: 'تأكيد كلمة المرور',
                    hintText: 'ادخل كلمة المرور',
                    obscureText: true,
                    onChanged: (data) {
                      confirmPass = data;
                    },
                  ),

                  const SizedBox(height: 15),
                  CustomButton(
                    text: 'إنشاء حساب',
                    onPressed: () async {
                      try {
                        if (formKey.currentState!.validate()) {
                          formKey.currentState!.save();
                          setState(() {
                            isLoading = true;
                          });
                          if (await register()) {
                            await Future.delayed(
                              Duration(seconds: 2),
                              () async {
                                showSnackBar(context, 'تم إنشاء حسابك بنجاح');
                              },
                            );

                            await Future.delayed(
                              Duration(seconds: 2),
                              () async {
                                showSnackBar(context, 'قم بتسجيل الدخول الان');
                                await Navigator.pushNamed(
                                  context,
                                  LoginScreen.id,
                                );
                              },
                            );
                          }
                        }
                      } catch (e) {
                        if (kDebugMode) {
                          print(e.toString());
                        }
                      } finally {
                        setState(() {
                          isLoading = false;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'يوجد لديك حساب بالفعل؟  ',
                        style: TextStyle(color: Colors.black87),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          'تسجيل الدخول',
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
