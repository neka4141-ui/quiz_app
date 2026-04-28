class Question {
  final String id;
  final String text;
  final String type; // 'multiple_choice', 'true_false'
  final List<String> options;
  final String correctAnswer;
  final int timeLimitSeconds;

  Question({
    required this.id,
    required this.text,
    required this.type,
    required this.options,
    required this.correctAnswer,
    required this.timeLimitSeconds,
  });

  factory Question.fromMap(Map<String, dynamic> map) {
    return Question(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
      type: map['type'] ?? 'multiple_choice',
      options: List<String>.from(map['options'] ?? []),
      correctAnswer: map['correctAnswer'] ?? '',
      timeLimitSeconds: (map['timeLimitSeconds'] as num?)?.toInt() ?? 30,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'type': type,
      'options': options,
      'correctAnswer': correctAnswer,
      'timeLimitSeconds': timeLimitSeconds,
    };
  }
}
