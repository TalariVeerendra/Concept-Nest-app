import 'package:conceptnest/home/widgets/number_system.dart';
import 'package:conceptnest/home/widgets/question_answer_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ResultScreen extends StatelessWidget {
  final List<Map<String, dynamic>> questions;
  final List<int?> userAnswers;

  ResultScreen({required this.questions, required this.userAnswers});

  @override
  Widget build(BuildContext context) {
    int score = 0;

    for (int i = 0; i < questions.length; i++) {
      if (userAnswers[i] == questions[i]["answer"]) {
        score++;
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text("Results")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            /// SCORE
            Text(
              "Score: $score / ${questions.length}",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),
            Lottie.asset(
              'assets/animations/order_success.json',
              width: 200,
              height: 200,
              repeat: false,
            ),
            SizedBox(height: 20),

            /// QUESTION REVIEW
            Expanded(
              child: ListView.builder(
                itemCount: questions.length,
                itemBuilder: (context, index) {
                  final q = questions[index];
                  final userAnswer = userAnswers[index];
                  final correctAnswer = q["answer"];
                  final isCorrect = userAnswer == correctAnswer;

                  return ListTile(
                    title: Text(q["question"]),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Text(
                        //   "Q${index + 1}. ${q["question"]}",
                        //   style: TextStyle(fontWeight: FontWeight.bold),
                        // ),
                        SizedBox(height: 6),

                        Text(
                          "Your Answer: ${userAnswer != null ? q["options"][userAnswer] : "Not Corrected"}",
                          style: TextStyle(
                            color: isCorrect ? Colors.green : Colors.red,
                            // color: Colors.greenAccent,
                          ),
                        ),

                        Text(
                          "Correct Answer: ${q["options"][correctAnswer]}",
                          style: TextStyle(color: Colors.green),
                        ),
                        SizedBox(height: 4),
                        // Correct answer (solution)
                        SizedBox(height: 4),
                        Text(
                          "Solution: ${q["solution"]}",
                          style: TextStyle(color: Colors.black87),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => NumberSystem()),
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Icon(Icons.done_rounded), Text("Done")],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
