import 'package:flutter/material.dart';
import 'package:tech_app/screens/categories/courses_category.dart';
import '/api/courses_api.dart';
import '/helper/constants.dart';
import '/helper/show_snack_bar.dart';
import '/models/category.dart';
import '/widgets/custom_appar.dart';

import '/widgets/custom_button.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key, this.isHomeScreen = false});
  final bool isHomeScreen;
  static String id = 'msm';
  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  bool isLoading = false;
  List<CategoryModel> categories = [];
  Future<void> getCategories() async {
    setState(() {
      isLoading = true;
    });
    categories = await CoursesApi.getCategories();
    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: widget.isHomeScreen == false
            ? CustomAppBar(
                title: 'الفئات',
                leading: Builder(
                  builder: (context) {
                    return BackButton(color: kTextColor);
                  },
                ),
              )
            : PreferredSize(preferredSize: Size(0, 0), child: Center()),

        body: isLoading == false
            ? RefreshIndicator(
                onRefresh: getCategories,
                child: Padding(
                  padding: widget.isHomeScreen
                      ? EdgeInsets.zero
                      : const EdgeInsets.all(16),
                  child: GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: categories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 320,
                    ),
                    itemBuilder: (context, index) {
                      return Card(
                        elevation: 5,
                        margin: EdgeInsets.all(8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.network(
                              '${kImageUrl}categories/${categories[index].catCover}',
                              height: 100,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                              ),
                              child: Text(
                                categories[index].name,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: kPrimaryColor,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                              ),
                              child: Text(
                                categories[index].description,
                                style: TextStyle(color: kPrimaryColor),
                              ),
                            ),
                            Text(
                              'عدد الكورسات : ${categories[index].coursesCount}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: kPrimaryColor,
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(bottom: 10),
                              height: 25,
                              child: CustomButton(
                                text: 'مشاهدة المزيد',
                                onPressed: () {
                                  categories[index].coursesCount == 0
                                      ? showSnackBar(
                                          context,
                                          'لايوجد كورسات حاليًا',
                                        )
                                      : Navigator.pushNamed(
                                          context,
                                          CoursesCategory.id,
                                          arguments: categories[index],
                                        );
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              )
            : Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
