// import 'package:e_commerce/controllers/auth_controller.dart';
// import 'package:e_commerce/utils/app_textstyles.dart';
// import 'package:e_commerce/view/signin_screen.dart';
import 'package:conceptnest/controller/authcontroller.dart';
import 'package:conceptnest/home/main_secreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool get isFirstPage => _currentPage == 0;

  bool get isLastPage => _currentPage == _items.length - 1;

  final List<OnboardingItem> _items = [
    OnboardingItem(
      description:
          'Simple Explanation + MCQs For\n'
          'UPSC, Banking , RRB And More',
      title: 'Learn Concepts Clearly',
      image: 'assets/image/image 3.jpeg',
    ),
    OnboardingItem(
      description:
          'Multiple-Choise Question With\n'
          'Easy Explanation For Every Answer',
      title: 'Practice With Smart MCQs',
      image: 'assets/image/image 1.jpeg',
    ),
    OnboardingItem(
      description:
          'Work Fully Offline\n'
          'No Login, No Distractions\n'
          'Study Anytime And Any Where',
      title: 'Offline , Simple , Focused',
      image: 'assets/image/image 2.jpeg',
    ),
  ];

  /// Handle the Get Started Button
  void _handleGetStarted() {
    final AuthController authController = Get.find<AuthController>();
    authController.setFirstTimeDone();
    Get.off(() => MainSecreen());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _items.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      !isLastPage
                          ? Align(
                              alignment: Alignment.topRight,
                              child: ElevatedButton(
                                onPressed: () {
                                   _handleGetStarted();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(
                                    context,
                                  ).primaryColor,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 32,
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                ),
                                child: Text(
                                  "Skip",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                      // Spacer(),
                      SizedBox(height: 70),
                      Image.asset(
                        _items[index].image,
                        height: MediaQuery.of(context).size.height * 0.4,
                      ),
                      const SizedBox(height: 40),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        child: Text(
                          _items[index].title,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: const Color.fromARGB(255, 100, 10, 218),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 0),
                        child: Text(
                          _items[index].description,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: const Color.fromARGB(255, 100, 10, 218),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _items.length,
                (index) => AnimatedContainer(
                  duration: Duration(microseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _currentPage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? Theme.of(context).primaryColor
                        : (isDark ? Colors.grey[700] : Colors.grey[300]),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: ElevatedButton(
              onPressed: () {
                if (_currentPage < _items.length - 1) {
                  _pageController.nextPage(
                    duration: Duration(microseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  _handleGetStarted();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                _currentPage == 0
                    ? 'Get Started'
                    : _currentPage == _items.length - 1
                    ? 'Finish'
                    : 'Next',
                style: TextStyle(
                  color: const Color.fromARGB(255, 239, 238, 240),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingItem {
  final String image;
  final String title;
  final String description;
  OnboardingItem({
    required this.description,
    required this.title,
    required this.image,
  });
}
