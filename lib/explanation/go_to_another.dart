import 'package:conceptnest/explanation/easyandhard_screen.dart';
// import 'package:conceptnest/home/widgets/question_screen.dart';
import 'package:flutter/material.dart';

class GoToAnother extends StatelessWidget {
  final Map data;
  const GoToAnother({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> skills = [];
    for (var s in data["skills"] ?? []) {
      if (s is Map<String, dynamic>) {
        skills.add(s);
      } else {
        skills.add({
          "title": s.toString(),
          "description": "",
          "level": ["Easy", "Medium", "Hard"],
        });
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(data["title"] ?? "")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("EXPLANATION", style: const TextStyle(fontSize: 24)),
                    SizedBox(height: 10),
                    Text(
                      data["description"] ?? "",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Skills:",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              skills.isNotEmpty
                  ? SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: skills.length,
                        itemBuilder: (_, index) {
                          final skill =
                              skills[index]; // Map with title + description
                          return _buildSkillCard(skill, context);
                        },
                      ),
                    )
                  : const Text("No skills available"),
            ],
          ),
        ),
      ),
    );
  }

  // Skill card styled like your _buildMatterCard
  Widget _buildSkillCard(Map skill, BuildContext context) {
    //  final skill = Map<String, dynamic>.from(skills[index]);
    return GestureDetector(
      onTap: () {
        // Optional: handle tap on skill
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                EasyAndHardScreen(data: Map<String, dynamic>.from(skill)),
          ),
        );
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('${skill["title"]} clicked!')));
      },
      child: Container(
        width: 220,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(2, 2),
            ),
          ],
          gradient: LinearGradient(
            colors: [Colors.blue.shade800, Colors.blue.shade600],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            // Centered Title
            Center(
              child: Text(
                skill["title"] ?? "No Title",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Bottom description overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      skill["title"] ?? "",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      skill["description"] ?? "",
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
