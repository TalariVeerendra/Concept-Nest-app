import 'package:conceptnest/home/recommend_screen.dart';
import 'package:conceptnest/home/search_screen.dart';
import 'package:flutter/material.dart';
//

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Colors.blue,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20), // 👈 AppBar radius
          ),
        ),
        title: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Icon(Icons.book_rounded),
              SizedBox(width: 5),
              Text(
                "Concept-Nest ",
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          //  Padding(padding: EdgeInsets.all(10), child: SearchScreen()),
          SizedBox(
            child: SearchScreen(),
          ),
          // SizedBox(height: 5),
          Expanded(child: ExplanationScreen()),

          // StoriesPage(),
        ],
      ),
    );
  }
}
