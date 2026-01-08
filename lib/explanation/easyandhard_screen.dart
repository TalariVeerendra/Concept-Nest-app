import 'package:conceptnest/explanation/questions_screen.dart';
import 'package:conceptnest/home/widgets/question_screen.dart';
import 'package:flutter/material.dart';
// import '../questions/question_screen.dart';

class EasyAndHardScreen extends StatelessWidget {
  final Map<String, dynamic> data;
  const EasyAndHardScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final List levels = data["level"] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text(data["title"])),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("EXAPLANATION", style: const TextStyle(fontSize: 24)),
                  Text(
                    data["description"],
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Levels",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: levels.length,
                itemBuilder: (_, index) {
                  final level = Map<String, dynamic>.from(levels[index]);

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuestionsScreen(
                            levelName: level["name"],
                            questions: List<Map<String, dynamic>>.from(
                              level["questions"],
                            ),
                          ),
                        ),
                      );
                    },

                    child: Container(
                      width: 200,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          colors: level["name"] == "Easy"
                              ? [Colors.green, Colors.greenAccent]
                              : level["name"] == "Medium"
                              ? [Colors.orange, Colors.deepOrange]
                              : [Colors.red, Colors.redAccent],
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              level["name"],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            // Text(
                            //   "${level["questions"].length} Questions",
                            //   style: const TextStyle(color: Colors.white70),
                            // ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
