class CategoryModel {
  int id;
  String name;
  String description;
  String catCover;
  int coursesCount;
  CategoryModel({
    required this.id,
    required this.name,
    required this.description,
    required this.catCover,
    required this.coursesCount,
  });

  factory CategoryModel.fromJson({jsonData}) {
    return CategoryModel(
      id: jsonData['id'],
      name: jsonData['name'],
      description: jsonData['description'],
      catCover: jsonData['cat_cover'],
      coursesCount: jsonData['courses_count'] ?? 0,
    );
  }
}

