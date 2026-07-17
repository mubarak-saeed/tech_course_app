import 'package:flutter/material.dart';
import 'package:tech_app/screens/courses/course_details_screen.dart';
import '/models/course.dart';
import '/widgets/course_card.dart';
import '/database/sql_helper.dart';

class CoursesFavorite extends StatefulWidget {
  const CoursesFavorite({super.key});

  static String id = 'fav';

  @override
  State<CoursesFavorite> createState() => _CoursesFavoriteState();
}

class _CoursesFavoriteState extends State<CoursesFavorite> {
  bool isLoading = false;
  List<CourseModel> coursesFav = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() => isLoading = true);
    try {
      final sql = SQLHelper.instance;
      final jsons = await sql.getFavoriteCourseJsons();
      final list = jsons.map((s) => CourseModel.fromJsonString(s)).toList();
      setState(() {
        coursesFav = list;
      });
    } catch (e) {
      // ignore
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: coursesFav.isEmpty
          ? Center(
              child: Text(
                'لا توجد دورات مفضلة',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          : GridView.builder(
              itemCount: coursesFav.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                mainAxisExtent: 265,
              ),
              itemBuilder: (context, index) {
                return CourseCard(
                  courseModel: coursesFav[index],
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      CourseDetailsScreen.id,
                      arguments: coursesFav[index],
                    );
                  },
                  onFavoriteChanged: (isFav) async {
                    // if user unfavorited from this screen, reload list
                    if (!isFav) await _loadFavorites();
                   
                  },
                );
              },
            ),
    );
  }
}
