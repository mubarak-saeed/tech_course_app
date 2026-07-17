import 'package:flutter/material.dart';
import 'package:tech_app/api/courses_api.dart';
import 'package:tech_app/models/category.dart';
import 'package:tech_app/models/course.dart';
import 'package:tech_app/screens/courses/course_details_screen.dart';
import 'package:tech_app/widgets/course_card.dart';
import 'package:tech_app/widgets/custom_appar.dart';

class CoursesCategory extends StatefulWidget {
  const CoursesCategory({super.key, required this.category});
  static String id = 'courses_category';
  final CategoryModel category;

  @override
  State<CoursesCategory> createState() => _CoursesCategoryState();
}

class _CoursesCategoryState extends State<CoursesCategory> {
  bool isLoading = false;
  List<CourseModel> coursesCat = [];

  Future<void> getCoursesByCategory() async {
    setState(() {
      isLoading = true;
    });
    List courses = await CoursesApi.getCourses();
    for (CourseModel course in courses) {
      if (course.categoryId == widget.category.id) {
        coursesCat.add(course);
      }
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getCoursesByCategory();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: CustomAppBar(
          title: widget.category.name,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: coursesCat.isNotEmpty
              ? GridView.builder(
                  itemCount: coursesCat.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    mainAxisExtent: 265,
                  ),
                  itemBuilder: (context, index) {
                    return CourseCard(
                      courseModel: coursesCat[index],
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          CourseDetailsScreen.id,
                          arguments: coursesCat[index],
                        );
                      },
                    );
                  },
                )
              : Center(
                  child: Text(
                    'لا توجد كورسات حاليا',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
        ),
      ),
    );
  }
}
