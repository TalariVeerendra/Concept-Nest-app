import 'package:conceptnest/home/bottom_navigation_screen.dart';
import 'package:conceptnest/home/widgets/question_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainScreenToOtnerScreen extends StatelessWidget {
  const MainScreenToOtnerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            // print(Get.key.currentState?.canPop());
            Get.back();
          },
        ),
        title: Text("UPSC"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 26, 14, 136),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Explanation",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      "UPSC Exam Pattern in Short",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 22,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "The UPSC Exam Pattern Consists of Three Stages :",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,

                        fontSize: 15,
                        color: Colors.white,
                        // decoration: TextDecoration.underline,
                        // decorationColor: Colors.white,
                        // decorationThickness: 2,
                      ),
                    ),
                    SizedBox(height: 1),
                    Container(height: 1, width: 280, color: Colors.white),
                    SizedBox(height: 20),
                    Text(
                      "Priliminary Examination",
                      style: TextStyle(
                        // fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Main Examination",
                      style: TextStyle(
                        // fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Personal Test(Interview)",
                      style: TextStyle(
                        // fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Preliminary Examinations are the first stage of a competitive exam process.They are used to screen candidates for the next level of selection.The exam usually consists of objective-type questions.Marks scored in prelims are often not counted in the final ranking.Only candidates who qualify prelims can appear for the main examination.Prelims help reduce the number of candidates for further stages. Preliminary Examinations are the first stage of a competitive exam process.They are used to screen candidates for the next level of selection.The exam usually consists of objective-type questions.Marks scored in prelims are often not counted in the final ranking.Only candidates who qualify prelims can appear for the main examination.Prelims help reduce the number of candidates for further stages",
                      maxLines: 10,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        // fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.white,
                      ),
                    ),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min, // 👈 important
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "View More",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          // SizedBox(width: 4),
                          Icon(
                            Icons.keyboard_arrow_down,
                            size: 20,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Text(
                "UPSC Related Subjects",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 200,
                child: GridView.builder(
                  padding: EdgeInsets.only(top: 10),
                  shrinkWrap: true,
                  // physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1, // 👈 2 cards per row
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: 8,
                  itemBuilder: (context, index) {
                    return _buildMatterCard(
                      "Number System Concepts",
                      "Total Concepts",
                      "",
                      context,
                      () {
                        // Get.to(() => QuestionScreen());
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      //  bottomNavigationBar: BottomNavigationScreen(),
    );
  }

  Widget _buildMatterCard(
    String name,
    String disc,
    String imageUrl,
    BuildContext context,
    VoidCallback onTap,
  ) {
    return Container(
      // padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),

      child: Column(
        // mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: GestureDetector(
              onTap: () {
                // Navigator.push(
                //   context,
                //   // MaterialPageRoute(builder: (context) => QuestionScreen()),
                // );
              },
              child: Container(
                height: 170,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.blue.shade400, Colors.blue.shade800],
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        "Number System",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // 🔹 BOTTOM TEXT
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.white,
                              Colors.black.withOpacity(0.6),
                            ],
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              disc,
                              maxLines: 2,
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

                    // 🔹 FAVOURITE ICON
                    Positioned(
                      top: 6,
                      right: 6,
                      child: IconButton(
                        icon: const Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
