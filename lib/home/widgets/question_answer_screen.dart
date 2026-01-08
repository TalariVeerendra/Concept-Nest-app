import 'package:conceptnest/home/widgets/result_screen.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';

class QuestionAnswerScreen extends StatefulWidget {
  @override
  State<QuestionAnswerScreen> createState() => _QuestionAnswerScreenState();
}

class _QuestionAnswerScreenState extends State<QuestionAnswerScreen> {
  int currentIndex = 0;

  final List<Map<String, dynamic>> allQuestions = [
    {
      "question": "What is Flutter?",
      "options": ["SDK", "Language", "IDE", "OS"],
      "answer": 0,
      "solution":
          "Flutter is an open-source UI software development kit created by Google.",
    },
    {
      "question": "What is Flutter?",
      "options": ["SDK", "Language", "IDE", "OS"],
      "answer": 0,
      "solution":
          "Flutter is an open-source UI software development kit created by Google.",
    },
    {
      "question": "What is Flutter?",
      "options": ["SDK", "Language", "IDE", "OS"],
      "answer": 0,
      "solution":
          "Flutter is an open-source UI software development kit created by Google.",
    },
    {
      "question": "What is Flutter?",
      "options": ["SDK", "Language", "IDE", "OS"],
      "answer": 0,
      "solution":
          "Flutter is an open-source UI software development kit created by Google.",
    },
    {
      "question": "Flutter is developed by?",
      "options": ["Apple", "Google", "Microsoft", "Amazon"],
      "answer": 1,
      "solution": "Flutter is developed and maintained by Google.",
    },
    {
      "question": "Which language Flutter uses?",
      "options": ["Java", "Kotlin", "Dart", "Swift"],
      "answer": 2,
      "solution": "Flutter apps are written in Dart programming language.",
    },
    {
      "question": ". Newspaper: Press:Cloth: ?",
      "options": [" Tailors", "Factory", "Mill", "Textile", "Fibre"],
      "answer": 2,
      "Solution ":
          "Just as newspaper is prepared in a press, cloth is manufactured in the mill",
    },
    {
      "question": "Bombay Maharashtra: Trivandrum: ?",
      "options": ["Calcutta", "Gujarath", "Rajasthan", "Kerala"],
      "answer": 3,
      "solution":
          "Bombay is the capital of Maharashtra. Similarly, Trivandrum is the capital of Kerala",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },
    {
      "question": ". Vigilant Alert: Viable: ?",
      "options": ["Active", "Gentle", "Hopeless", "Feasible", "Useful"],
      "answer": 3,
      "solution":
          "Alert is the synonym of Vigilant. Similarly, the synonym of Viable is Feasible",
    },

    // add up to 10 questions
  ];

  List<Map<String, dynamic>> questions = [];

  List<int?> userAnswers = [];
  int? selectedOption;

  @override
  void initState() {
    super.initState();
    loadQuestions();
    // userAnswers = List.filled(questions.length, null);
  }

  Future<void> loadQuestions() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> usedIndexes = prefs.getStringList('usedQuestions') ?? [];

    Set<int> used = usedIndexes.map(int.parse).toSet();

    List<int> availableIndexes = List.generate(
      allQuestions.length,
      (index) => index,
    ).where((i) => !used.contains(i)).toList();

    if (availableIndexes.length < 10) {
      used.clear();
      availableIndexes = List.generate(allQuestions.length, (index) => index);
    }


  availableIndexes.shuffle(Random());

    List<int> selectedIndexes = availableIndexes.take(10).toList();

    questions = selectedIndexes.map((i) => allQuestions[i]).toList();

    used.addAll(selectedIndexes);

    await prefs.setStringList(
      'usedQuestions',
      used.map((e) => e.toString()).toList(),
    );

    userAnswers = List.filled(questions.length, null);

    setState(() {});
  }

    @override
    Widget build(BuildContext context) {
      final question = questions[currentIndex];
      // questions = allQuestions.take(10).toList();

      return Scaffold(
        appBar: AppBar(
          title: Text("Question ${currentIndex + 1}/${questions.length}"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Question
              Text(
                question["question"],
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20),

              /// Options
              ...List.generate(
                question["options"].length,
                (index) => RadioListTile<int>(
                  value: index,
                  groupValue: userAnswers[currentIndex],

                  onChanged: (value) {
                    setState(() {
                      userAnswers[currentIndex] = value;
                    });
                    //  print("Q$currentIndex Selected: $value");
                  },
                  title: Text(question["options"][index]),
                ),
              ),

              Spacer(),

              /// Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// Previous Button
                  ElevatedButton(
                    onPressed: currentIndex == 0
                        ? null
                        : () {
                            setState(() {
                              currentIndex--;
                              selectedOption = null;
                            });
                          },
                    child: Text("Previous"),
                  ),

                  /// Next / Submit Button
                  ElevatedButton(
                    onPressed: () {
                      if (currentIndex < questions.length - 1) {
                        setState(() {
                          currentIndex++;
                          // selectedOption = userAnswers[currentIndex];
                        });
                      } else {
                        // Submit logic
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text("Test Completed"),
                            content: Text("You have finished the test."),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ResultScreen(
                                        questions: questions,
                                        userAnswers: userAnswers,
                                      ),
                                    ),
                                  );
                                },
                                child: Text("OK"),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                    child: Text(
                      currentIndex == questions.length - 1 ? "Submit" : "Next",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
  }
