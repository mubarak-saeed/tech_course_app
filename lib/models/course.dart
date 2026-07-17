import '/models/category.dart';
import 'instructor.dart';
import 'dart:convert';

class CourseModel {
  int id;
  String title;
  String description;
  String coverImage;
  String price;
  String startDate;
  String endDate;
  int categoryId;
  Instructor instructor;
  CategoryModel category;
  bool isFavorite; // optional local flag
  int rating;

  CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.coverImage,
    required this.price,
    required this.startDate,
    required this.endDate,
    required this.instructor,
    required this.category,
    required this.categoryId,
    this.isFavorite = false,
    this.rating = 0,
  });

  factory CourseModel.fromJson({dynamic jsonData}) {
    return CourseModel(
      id: jsonData['id'],
      title: jsonData['title'] ?? '',
      description: jsonData['description'] ?? '',
      coverImage: jsonData['cover'] ?? '',
      price: jsonData['price'] ?? '',
      startDate: jsonData['start_date'] ?? '',
      endDate: jsonData['end_date'] ?? '',
      categoryId: jsonData['category_id'] ?? 0,
      instructor: Instructor.fromJson(jsonData: jsonData['instructor']),
      category: CategoryModel.fromJson(jsonData: jsonData['category']),
      isFavorite:
          jsonData['is_favorite'] == true || jsonData['is_favorite'] == 1,
      rating: (jsonData['ratings_count']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'cover': coverImage,
      'price': price,
      'start_date': startDate,
      'end_date': endDate,
      'category_id': categoryId,
      'instructor': {
        'id': instructor.id,
        'name': instructor.name,
        'bio': instructor.bio,
      },
      'category': {
        'id': category.id,
        'name': category.name,
        'description': category.description,
        'cat_cover': category.catCover,
        'courses_count': category.coursesCount,
      },
      'is_favorite': isFavorite,
      'ratings_count': rating,
    };
  }

  String toJsonString() => json.encode(toJson());

  factory CourseModel.fromJsonString(String jsonString) {
    final data = json.decode(jsonString);
    return CourseModel.fromJson(jsonData: data);
  }
}
