import 'package:conceptnest/explanation/questions_screen.dart';
import 'package:flutter/material.dart';
// import 'question_screen.dart';

class QuestionSetScreen extends StatelessWidget {
  final Map<String, dynamic> level;
  const QuestionSetScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    final List questionSets = level["questions_sets"] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text(level["name"] ?? "Questions")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: questionSets.length,
          itemBuilder: (_, index) {
            final set = Map<String, dynamic>.from(questionSets[index]);
            return GestureDetector(
              onTap: () {
                //  Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (_) => QuestionsScreen(
                //       title: set["questions"],
                //       questions: List<Map<String, dynamic>>.from(
                //         level["questions"],
                //       ),
                //     ),
                //   ),
                // );
              },
              child: Container(
                width: 180,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    set["title"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
