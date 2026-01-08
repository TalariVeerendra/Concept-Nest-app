import 'package:conceptnest/services/favourites_services.dart';
import 'package:flutter/material.dart';
// import '../services/favorite_service.dart';
import '../services/question_services.dart';
import '../explanation/go_to_another.dart';

class LearningScreen extends StatelessWidget {
  const LearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoriteService favoriteService = FavoriteService();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Learning",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 13, 3, 155),
          ),
        ),
      ),
      body: FutureBuilder<List<String>>(
        future: favoriteService.getFavorites(),
        builder: (context, favSnapshot) {
          if (!favSnapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final favoriteIds = favSnapshot.data!;

          if (favoriteIds.isEmpty) {
            return const Center(child: Text("No Learnings"));
          }

          return FutureBuilder<List<dynamic>>(
            future: DataService.getRecommended(),
            builder: (context, dataSnapshot) {
              if (!dataSnapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final allItems = dataSnapshot.data!;
              final favoriteItems = allItems
                  .where((item) => favoriteIds.contains(item["id"].toString()))
                  .toList();

              if (favoriteItems.isEmpty) {
                return const Center(child: Text("No Learnings"));
              }

              return ListView.separated(
                padding: const EdgeInsets.all(10),
                itemCount: favoriteItems.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12) ,
                itemBuilder: (context, index) {
                  final item = favoriteItems[index];

                  return Container(
                    height: 250,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 6),
                      ],
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade800, Colors.blue.shade800],
                      ),
                    ),
                    child: Stack(
                      children: [
                        Center(
                          child: Text(
                            item["title"] ?? "No Title",
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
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
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.7),
                                ],
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item["title"],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  item["description"],
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 6,
                          right: 6,
                          child: Icon(
                            Icons.favorite_rounded,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                    
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
