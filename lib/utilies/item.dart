class Question {
  final String question;
  final List<String> options;
  final int answer;

  Question({
    required this.question,
    required this.options,
    required this.answer,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      question: json['question'],
      options: List<String>.from(json['options']),
      answer: json['answer'],
    );
  }
}

class Level {
  final String name;
  final List<Question> questions;

  Level({required this.name, required this.questions});

  factory Level.fromJson(Map<String, dynamic> json) {
    return Level(
      name: json['name'],
      questions:
          (json['questions'] as List<dynamic>?)
              ?.map((q) => Question.fromJson(q))
              .toList() ??
          [],
    );
  }
}

class Skill {
  final String title;
  final String description;
  final List<Level> level;

  Skill({required this.title, required this.description, required this.level});

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      title: json['title'],
      description: json['description'],
      level:
          (json['level'] as List<dynamic>?)
              ?.map((l) => Level.fromJson(l))
              .toList() ??
          [],
    );
  }
}

class Recommended {
  final int id;
  final String title;
  final String description;
  final String image;
  final List<Skill> skills;

  Recommended({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.skills,
  });

  factory Recommended.fromJson(Map<String, dynamic> json) {
    return Recommended(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      image: json['image'] ?? '',
      skills:
          (json['skills'] as List<dynamic>?)
              ?.map((s) => Skill.fromJson(s))
              .toList() ??
          [],
    );
  }
}
