import 'package:conceptnest/explanation/explanation_screen.dart';
import 'package:conceptnest/explanation/go_to_another.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class ResultsScreen extends StatelessWidget {
  final String levelName;
  final List<Map<String, dynamic>> questions;
  final List<int> selectedAnswers;

  const ResultsScreen({
    super.key,
    required this.levelName,
    required this.questions,
    required this.selectedAnswers,
  });

  @override
  Widget build(BuildContext context) {
    int correctCount = 0;

    for (int i = 0; i < questions.length; i++) {
      if (selectedAnswers[i] == questions[i]['answer']) {
        correctCount++;
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text("Results - $levelName")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child:Column(
                children: [
                   Text(
                    "Score: $correctCount / ${questions.length}",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  Lottie.asset(
                    'assets/animations/order_success.json',
                    width: 150,
                    height: 150,
                    repeat: false,
                  ),
                ],
              )
             
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: questions.length,
                itemBuilder: (context, index) {
                  final question = questions[index];
                  final userAnswerIndex = selectedAnswers[index];
                  final correctAnswerIndex = question['answer'];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${index + 1}. ${question['question']}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: question['options'].length,
                          itemBuilder: (context, optionIndex) {
                            final option = question['options'][optionIndex];
                            Color textColor = Colors.black;

                            if (optionIndex == correctAnswerIndex) {
                              textColor = Colors.green;
                            }
                            if (optionIndex == userAnswerIndex &&
                                userAnswerIndex != correctAnswerIndex) {
                              textColor = Colors.red;
                            }

                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Text(
                                "${optionIndex + 1}. $option",
                                style: TextStyle(
                                  color: textColor,
                                  fontWeight: optionIndex == correctAnswerIndex
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Center(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: TextButton(
                  onPressed: () {
                    Get.to(() => ExplanationScreen());
                  },
                  child: Text("Done", style: TextStyle(color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
