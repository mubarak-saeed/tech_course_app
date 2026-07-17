import 'dart:convert';

import '/models/category.dart';
import '/models/course.dart';
import 'api.dart';

class CoursesApi {
  static Future<List<CourseModel>> getCourses() async {
    List<CourseModel> courses = [];
    final response = await Api.get('courses');
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      for (var course in data) {
        courses.add(CourseModel.fromJson(jsonData: course));
      }
    }
    return courses;
  }

  // // Get courses by category
  // static Future<List<CourseModel>> getCoursesByCategory(categoryId) async {
  //   final response = await Api.get('courses/category/$categoryId');
  //   List<CourseModel> courses = [];
  //   if (response.statusCode == 200) {
  //     List data = jsonDecode(response.body);
  //     for (var course in data) {
  //       courses.add(CourseModel.fromJson(jsonData: course));
  //     }
  //   }
  //   return courses;
  // }

  static Future<List<CategoryModel>> getCategories() async {
    final response = await Api.get('categories');
    List<CategoryModel> categories = [];
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      for (var category in data) {
        categories.add(CategoryModel.fromJson(jsonData: category));
      }
    }
    return categories;
  }
}
