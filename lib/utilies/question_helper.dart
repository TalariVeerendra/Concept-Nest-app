List<Map<String, dynamic>> getQuestions({
  required Map<String, dynamic> jsonData,
  required String subjectId,
  required String topicId,
  required String count,
}) {
  final subjects = jsonData["subjects"] as List;

  final subject = subjects.firstWhere((s) => s["subject_id"] == subjectId);

  final topics = subject["topics"] as List;

  final topic = topics.firstWhere((t) => t["topic_id"] == topicId);

  final List questions = topic["question_sets"][count] ?? [];

  return questions.cast<Map<String, dynamic>>();
}
