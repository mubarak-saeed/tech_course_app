import 'package:flutter/material.dart';
import '/api/user_api.dart';
import '/models/user.dart';
import '/screens/auth/login_screen.dart';
import '/helper/constants.dart';
import '/widgets/custom_text_field.dart';
import '/helper/session.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  static String id = 'Account Screen';

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool? textFieldEnabled = false;
  UserModel user = UserModel(
    id: 1,
    name: '',
    email: '',
    phone: '',
    password: '',
    role: '',
  );

  @override
  void initState() {
    super.initState();
    // getUser();
  }

  Future<void> getUser() async {
    var user1 = await UserApi.getUser(1);
    setState(() {
      if (user1 != null) {
        user = user1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (user.id == 0) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              CircleAvatar(
                radius: 50,
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/logo.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          textFieldEnabled = true;
                        });
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'تعديل الحساب',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(Icons.account_circle_outlined, size: 18),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () async {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return Directionality(
                              textDirection: TextDirection.rtl,
                              child: AlertDialog(
                                title: Text(
                                  'تسجيل الخروج',
                                  style: TextStyle(fontSize: 16),
                                ),
                                content: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text(
                                      'هل تريد تسجيل الخروج ؟',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Icon(
                                      Icons.warning,
                                      color: const Color(0xFFB95149),
                                    ),
                                  ],
                                ),
                                actions: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child: Text('إلغاء'),
                                      ),
                                      SizedBox(width: 7.5),
                                      ElevatedButton(
                                        onPressed: () async {
                                          // Clear session
                                          await Session.clearSession();

                                          Navigator.pushNamedAndRemoveUntil(
                                            context,
                                            LoginScreen.id,
                                            (route) => false,
                                          );
                                        },
                                        child: Text('خروج'),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'تسجيل الخروج',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(Icons.logout, size: 18),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              CustomFormTextField(
                onChanged: (data) {
                  user.name = data;
                },
                initialValue: user.name,
                enabled: textFieldEnabled,
                labelText: 'الاسم',
                prefixIcon: Icon(Icons.account_circle),
              ),
              CustomFormTextField(
                onChanged: (data) {
                  user.email = data;
                },
                initialValue: user.email,
                enabled: textFieldEnabled,
                labelText: 'البريد الإلكتروني',
                prefixIcon: Icon(Icons.email),
                keyboardType: TextInputType.emailAddress,
              ),
              CustomFormTextField(
                onChanged: (data) {
                  user.phone = data;
                },
                initialValue: user.phone,
                enabled: textFieldEnabled,
                labelText: 'رقم الهاتف',
                prefixIcon: Icon(Icons.phone),
                keyboardType: TextInputType.phone,
              ),
              CustomFormTextField(
                onChanged: (data) {
                  user.password = data;
                },
                initialValue: user.password,
                enabled: textFieldEnabled,
                labelText: 'كلمة المرور',
                prefixIcon: Icon(Icons.password),
                // obscureText: true,
              ),
              const SizedBox(height: 15),
              textFieldEnabled == true
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              textFieldEnabled = false;
                            });
                          },
                          style: ButtonStyle(
                            foregroundColor: WidgetStatePropertyAll(
                              Colors.white,
                            ),
                            backgroundColor: WidgetStatePropertyAll(
                              kPrimaryColor,
                            ),
                          ),
                          child: Text('إلغاء'),
                        ),
                        const SizedBox(width: 20),
                        ElevatedButton(
                          onPressed: () async {
                            await UserApi.updateUser(user.id, user.toJson());
                          },
                          style: ButtonStyle(
                            foregroundColor: WidgetStatePropertyAll(
                              Colors.white,
                            ),
                            backgroundColor: WidgetStatePropertyAll(
                              kPrimaryColor,
                            ),
                          ),
                          child: Text('حفظ'),
                        ),
                      ],
                    )
                  : Center(),
            ],
          ),
        ),
      ),
    );
  }
}
