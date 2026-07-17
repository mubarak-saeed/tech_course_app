class Certificate {
  final int id;
  final int userId;
  final int courseId;
  final String pdfUrl;

  Certificate({
    required this.id,
    required this.userId,
    required this.courseId,
    required this.pdfUrl,
  });

  factory Certificate.fromJson(jsonData) {
    return Certificate(
      id: jsonData['id'],
      userId: jsonData['user_id'],
      courseId: jsonData['course_id'],
      pdfUrl: jsonData['pdf_url'],
    );
  }
}
