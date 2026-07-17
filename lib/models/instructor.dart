
class Instructor {
  final int id;
  final String name;
  final String bio;

  Instructor({required this.id, required this.name, required this.bio});

  factory Instructor.fromJson({jsonData}){
    return Instructor(id: jsonData['id'], name: jsonData['name'], bio: jsonData['bio']);
  }
}
