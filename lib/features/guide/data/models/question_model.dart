class QuestionModel {
  const QuestionModel({
    required this.id,
    required this.question,
    required this.explanation,
    required this.example,
    required this.category,
    required this.youtubeVideoUrl,
  });

  final String id;
  final String question;
  final String explanation;
  final String example;
  final String category;
  final String youtubeVideoUrl;

  factory QuestionModel.fromFirestore(Map<String, dynamic> json, {required String documentId}) => QuestionModel(
    id: json['id'] as String? ?? documentId,
    question: json['question'] as String? ?? '',
    explanation: json['explanation'] as String? ?? '',
    example: json['example'] as String? ?? '',
    category: json['category'] as String? ?? '',
    youtubeVideoUrl: json['youtubeVideoUrl'] as String? ?? '',
  );
}
