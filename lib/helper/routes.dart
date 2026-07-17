import 'package:flutter/material.dart';
import 'package:tech_app/screens/courses/my_courses_screen.dart';

import '/screens/categories/courses_category.dart';
import '/screens/courses/course_details_screen.dart';
import '/screens/categories/categories_screen.dart';
import '/screens/account/account_screen.dart';
import '/screens/auth/forgot_password_screen.dart';
import '/screens/auth/login_screen.dart';
import '/screens/auth/register_screen.dart';
import '/screens/courses/courses_favorite.dart';
import '/screens/courses/courses_list_screen.dart';
import '/screens/notifications/notifications_screen.dart';
import '/screens/splash_screen.dart';
import '/screens/home_screen.dart';
import '/screens/onboarding_screen.dart';
import '/models/category.dart';
import '/models/course.dart';

final String initialRoute = HomeScreen.id;

Map<String, WidgetBuilder> get myRoutes {
  return {
    MyCoursesScreen.id: (context) => MyCoursesScreen(),
    HomeScreen.id: (context) => HomeScreen(),
    CategoryScreen.id: (context) => CategoryScreen(),
    AccountScreen.id: (context) => AccountScreen(),
    SplashScreen.id: (context) => SplashScreen(),
    OnboardingScreen.id: (context) => OnboardingScreen(),
    LoginScreen.id: (context) => LoginScreen(),
    ForgotPasswordScreen.id: (context) => ForgotPasswordScreen(),
    RegisterScreen.id: (context) => RegisterScreen(),
    CoursesListScreen.id: (context) => CoursesListScreen(),
    NotificationsScreen.id: (context) => NotificationsScreen(),
    CoursesFavorite.id: (context) => CoursesFavorite(),
    CoursesCategory.id: (context) => CoursesCategory(
      category: ModalRoute.of(context)!.settings.arguments as CategoryModel,
    ),
    CourseDetailsScreen.id: (context) => CourseDetailsScreen(
      courseModel: ModalRoute.of(context)!.settings.arguments as CourseModel,
    ),
  };
}
