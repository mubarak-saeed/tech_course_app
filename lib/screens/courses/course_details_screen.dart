import 'package:flutter/material.dart';
import 'package:tech_app/widgets/custom_button.dart';
import '/helper/constants.dart';
import '/widgets/custom_appar.dart';
import '../../models/course.dart';

class CourseDetailsScreen extends StatefulWidget {
  static String id = 'course_details';
  const CourseDetailsScreen({super.key, required this.courseModel});
  final CourseModel courseModel;

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'تفاصيل الكورس',
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: Colors.white),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              SizedBox(
                height: 200,
                width: double.infinity,
                child: Image.network(
                  '${kImageUrl}courses/${widget.courseModel.coverImage}',
                  fit: BoxFit.fill,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                widget.courseModel.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                'السعر: \$${widget.courseModel.price}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: kPrimaryColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'المدرب: ${widget.courseModel.instructor.name}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                widget.courseModel.description,
                style: const TextStyle(fontSize: 16),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // SizedBox(width: 200),
                  CustomButton(text: 'تسجيل الآن', onPressed: () {}),
                  SizedBox(width: 16),
                  CustomButton(
                    text: 'تقييم الكورس',
                    onPressed: () {},
                    backgroundColor: kSecondaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
