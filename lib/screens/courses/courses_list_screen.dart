import 'package:flutter/material.dart';
import '/screens/categories/categories_screen.dart';
import '/screens/categories/courses_category.dart';
import '/api/courses_api.dart';
import '/models/course.dart';
import '/screens/courses/course_details_screen.dart';
import '/widgets/course_card.dart';

import '/models/category.dart';

class CoursesListScreen extends StatefulWidget {
  static String id = 'courses_screen';
  const CoursesListScreen({super.key});

  @override
  State<CoursesListScreen> createState() => _CoursesListScreenState();
}

class _CoursesListScreenState extends State<CoursesListScreen> {
  bool isLoading = false;
  List<CourseModel> courses = [];
  List<CategoryModel> categories = [];

  @override
  void initState() {
    super.initState();
    fetchCourses();
  }

  Future<void> fetchCourses() async {
    setState(() => isLoading = true);
    courses = await CoursesApi.getCourses();
    categories = await CoursesApi.getCategories();
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading == false
          ? RefreshIndicator(
              onRefresh: fetchCourses,
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: CustomRow(
                      onPressed: () {
                        Navigator.pushNamed(context, CategoryScreen.id);
                      },
                      text: 'الفئات',
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 40,
                      child: ListView.builder(
                        itemCount: categories.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return CustomIconBtn(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                CoursesCategory.id,
                                arguments: categories[index],
                              );
                            },
                            title: categories[index].name,
                          );
                        },
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      childCount: categories.length,
                      (context, catindex) {
                        return categories[catindex].coursesCount != 0
                            ? Column(
                                children: [
                                  CustomRow(
                                    onPressed: () {
                                      Navigator.pushNamed(
                                        context,
                                        CoursesCategory.id,
                                        arguments: categories[catindex],
                                      );
                                    },
                                    text: categories[catindex].name,
                                  ),
                                  SizedBox(
                                    height: 280,
                                    child: ListView.builder(
                                      itemCount: courses.length,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, courseindex) {
                                        return courses[courseindex]
                                                    .category
                                                    .name ==
                                                categories[catindex].name
                                            ? Container(
                                                margin: EdgeInsets.all(8),
                                                width: 200,
                                                child: CourseCard(
                                                  onPressed: () {
                                                    Navigator.pushNamed(
                                                      context,
                                                      CourseDetailsScreen.id,
                                                      arguments:
                                                          courses[courseindex],
                                                    );
                                                  },
                                                  courseModel:
                                                      courses[courseindex],
                                                ),
                                              )
                                            : Center();
                                      },
                                    ),
                                  ),
                                ],
                              )
                            : Center();
                      },
                    ),
                  ),
                ],
              ),
            )
          : Center(child: CircularProgressIndicator()),
    );
  }
}

class CustomRow extends StatelessWidget {
  const CustomRow({super.key, required this.onPressed, required this.text});
  final VoidCallback onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        IconButton(
          onPressed: onPressed,
          iconSize: 18,
          color: Colors.blueAccent,
          icon: Row(
            children: [
              Text(
                'المزيد',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              Icon(Icons.arrow_forward_ios),
            ],
          ),
        ),
      ],
    );
  }
}

class CustomIconBtn extends StatelessWidget {
  const CustomIconBtn({
    super.key,
    required this.onPressed,
    required this.title,
  });
  final VoidCallback onPressed;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: IconButton.filledTonal(
        style: IconButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
            side: BorderSide(color: Colors.blueAccent),
          ),
        ),

        onPressed: onPressed,
        icon: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
