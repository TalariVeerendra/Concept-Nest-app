import 'package:conceptnest/explanation/results_screen.dart';
import 'package:conceptnest/home/widgets/result_screen.dart';
import 'package:flutter/material.dart';

class QuestionsScreen extends StatefulWidget {
  final String levelName;
  final List<Map<String, dynamic>> questions;

  const QuestionsScreen({
    super.key,
    required this.levelName,
    required this.questions,
  });

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  int currentIndex = 0;

  // store selected answer for each question
  late List<int?> selectedAnswers;

  late final List<Map<String, dynamic>> limitedQuestions;

  @override
  void initState() {
    super.initState();
    limitedQuestions = widget.questions.take(10).toList();
    selectedAnswers = List<int?>.filled(limitedQuestions.length, null);
  }

  @override
  Widget build(BuildContext context) {
    final question = limitedQuestions[currentIndex];

    return Scaffold(
      appBar: AppBar(title: Text("${widget.levelName} Level")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Question count
            Text(
              "Question ${currentIndex + 1} of ${limitedQuestions.length}",
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 10),

            // Question text
            Text(
              question["question"],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // OPTIONS
            ...List.generate(question["options"].length, (index) {
              return Card(
                child: RadioListTile<int>(
                  value: index,
                  groupValue: selectedAnswers[currentIndex],
                  onChanged: (value) {
                    setState(() {
                      selectedAnswers[currentIndex] = value;
                    });
                  },
                  title: Text(question["options"][index]),
                ),
              );
            }),

            const Spacer(),

            // PREVIOUS + NEXT BUTTONS
            Row(
              children: [
                // PREVIOUS
                Expanded(
                  child: ElevatedButton(
                    onPressed: currentIndex == 0
                        ? null
                        : () {
                            setState(() {
                              currentIndex--;
                            });
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text(
                      "Previous",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // NEXT / FINISH
                Expanded(
                  child: ElevatedButton(
                    onPressed: selectedAnswers[currentIndex] == null
                        ? null
                        : () {
                            if (currentIndex < limitedQuestions.length - 1) {
                              setState(() {
                                currentIndex++;
                              });
                            } else {
                              _showFinishDialog(context);
                            }
                          },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedAnswers == null
                          ? Colors
                                .grey 
                          : Colors.blue, // Active color
                      padding: EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      currentIndex == limitedQuestions.length - 1
                          ? "Finish"
                          : "Next",

                          style: TextStyle(
                            color:   Colors.black, 
                          ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showFinishDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Test Completed"),
        content: const Text("You have completed 10 questions."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => ResultsScreen(
                  levelName: widget.levelName,
                  questions: limitedQuestions,
                  selectedAnswers: selectedAnswers.map((e) => e ?? -1).toList(),
                ),
              ),
            ),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
